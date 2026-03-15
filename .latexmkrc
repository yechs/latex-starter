# 1: pdflatex, as specified by $pdflatex variable
# 4: lualatex, as specified by the $lualatex variable
# 5: xelatex, as specified by the $xelatex variable
$pdf_mode = 4;

# option 2 is same as 1 (run biber when necessary), but also deletes the
# regeneratable bbl-file in a clenaup (`latexmk -c`).
$bibtex_use = 2;

@default_files = ('paper.tex');

$emulate_aux = 1;
$aux_dir = "build";

push @extra_pdflatex_options, '-synctex=1', '-interaction=nonstopmode';
push @extra_lualatex_options, '-synctex=1', '-interaction=nonstopmode';
push @extra_xelatex_options, '-synctex=1', '-interaction=nonstopmode';

push @generated_exts, 'loe', 'lol', 'run.xml', 'glg', 'glstex';
