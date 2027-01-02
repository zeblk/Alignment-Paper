# Write SyncTeX data on every build, however it is started.
#
# LaTeX Workshop passes -synctex=1 itself, but a plain `latexmk -pdf` from a
# terminal does not. A build without it deletes the existing .synctex.gz, and
# the editor's next build then sees an up-to-date PDF and does not write a new
# one, so jumping between the PDF and the source stops working until the
# source changes again. Setting the flag here makes every build the same.
$pdf_mode = 1;
$pdflatex = 'pdflatex -synctex=1 %O %S';

# Build the unnumbered copy from the same source, so both SyncTeX files
# point to the editor's .tex file. -norc keeps the second build from recursing.
$success_cmd = 'internal build_clean_paper';
sub build_clean_paper {
    return 0 unless $root_filename eq 'PNAS second submission';
    system('latexmk', '-norc', '-pdf', '-synctex=1', '-interaction=nonstopmode',
           '-file-line-error', '-halt-on-error', "-jobname=$root_filename (clean)",
           '-usepretex=\def\CleanCopy{}', "$root_filename.tex") == 0
        or die "Clean paper build failed. See $root_filename (clean).log\n";
    return 0;
}
