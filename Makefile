# Build latex/paper-cvpr.tex into latex/paper-cvpr.pdf
#   make        - build the PDF (pdflatex + bibtex + pdflatex x2)
#   make clean  - remove auxiliary files
#   make distclean - also remove the PDF
#   make rebuild   - remove everything and build from scratch (refreshes the bibliography)

LATEXDIR := latex
MAIN     := example_paper
PDFLATEX := pdflatex -interaction=nonstopmode -halt-on-error -file-line-error
BIBTEX   := bibtex

SOURCES := $(shell find $(LATEXDIR) -name '*.tex' -o -name '*.bib' -o -name '*.sty' -o -name '*.bst' -o -name '*.cls')
FIGURES := $(shell find $(LATEXDIR)/figure $(LATEXDIR)/tikz -type f 2>/dev/null)

.PHONY: all clean distclean rebuild

PDF      := $(LATEXDIR)/$(MAIN).pdf

all: $(PDF)

$(PDF): $(filter-out $(PDF),$(SOURCES)) $(FIGURES)
	cd $(LATEXDIR) && $(PDFLATEX) $(MAIN).tex
	cd $(LATEXDIR) && $(BIBTEX) $(MAIN)
	cd $(LATEXDIR) && $(PDFLATEX) $(MAIN).tex
	cd $(LATEXDIR) && $(PDFLATEX) $(MAIN).tex

clean:
	cd $(LATEXDIR) && rm -f $(MAIN).aux $(MAIN).bbl $(MAIN).blg $(MAIN).log \
		$(MAIN).out $(MAIN).brf $(MAIN).toc $(MAIN).lof $(MAIN).lot $(MAIN).fls \
		$(MAIN).fdb_latexmk $(MAIN).synctex.gz *.aux

distclean: clean
	rm -f $(PDF)

rebuild: distclean
	$(MAKE) all
