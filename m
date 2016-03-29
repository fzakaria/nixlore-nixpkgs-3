From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: R library tikzDevice cannot create metrics dictionary
Date: Tue, 29 Mar 2016 15:18:30 +0000
Message-ID: <14303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14303
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info

To make sure that we are on the same page:
- Kernel: 4.4.5
- System: NixOS 16.09.git.3a691ea
- Nix version: 1.11.2
- Nixpkgs version: 16.09.git.3a691ea
## Describe your issue here

Generating plots in R with ggplot2 and tikzDevice fails due to errors from LaTeX. Plotting to an X window works, so I believe the problem is with tikzDevice.
### Expected result

tikzDevice produces a TikZ file at the specified location.
### Actual result

Plotting fails with this error message:
```
Creating temporary TikZ metrics dictionary at:
        /tmp/RtmpLGKCvX/tikzMetricsDictionary
Using TikZ metrics dictionary at:
        /tmp/RtmpLGKCvX/tikzMetricsDictionary
Measuring dimensions of:  Unit Cell
\documentclass[10pt]{article}

\usepackage{tikz}

\usepackage[active,tightpage,psfixbb]{preview}

\PreviewEnvironment{pgfpicture}

\setlength\PreviewBorder{0pt}

\usepackage[T1]{fontenc}

\usetikzlibrary{calc}

\batchmode
\begin{document}
\begin{tikzpicture}
\node[inner sep=0pt, outer sep=0pt, scale=1.2] (TeX) { Unit Cell};
\path let \p1 = ($(TeX.east) - (TeX.west)$),
    \n1 = {veclen(\x1,\y1)} in (TeX.east) -- (TeX.west)
    node{ \typeout{tikzTeXWidth=\n1} };
\makeatletter
\@@end
This is pdfTeX, Version 3.14159265-2.6-1.40.16 (TeX Live 2015/NixOS.org) (preloaded format=pdflatex 2016.3.13)  29 MAR 2016 10:09
entering extended mode
 restricted \write18 enabled.
 %&-line parsing enabled.
**/tmp/RtmpLGKCvX/tikzStringWidthCalc.tex
(/tmp/RtmpLGKCvX/tikzStringWidthCalc.tex
LaTeX2e <2014/05/01>
Babel <3.9l> and hyphenation patterns for 21 languages loaded.

(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/latex/base/article.cls
Document Class: article 2014/09/29 v1.4h Standard LaTeX document class

(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/latex/base/size10.clo
File: size10.clo 2014/09/29 v1.4h Standard LaTeX file (size option)
)
\c@part=\count79
\c@section=\count80
\c@subsection=\count81
\c@subsubsection=\count82
\c@paragraph=\count83
\c@subparagraph=\count84
\c@figure=\count85
\c@table=\count86
\abovecaptionskip=\skip41
\belowcaptionskip=\skip42
\bibindent=\dimen102
)
(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/latex/pgf/frontendlayer/tikz.sty
(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/latex/pgf/basiclayer/pgf.sty
(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/latex/pgf/utilities/pgfrcs.sty
(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/generic/pgf/utilities/pgfutil-common.tex
\pgfutil@everybye=\toks14
\pgfutil@tempdima=\dimen103
\pgfutil@tempdimb=\dimen104

(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/generic/pgf/utilities/pgfutil-common-lists.tex))
(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/generic/pgf/utilities/pgfutil-latex.def
\pgfutil@abb=\box26

(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/latex/ms/everyshi.sty
Package: everyshi 2001/05/15 v3.00 EveryShipout Package (MS)
))
(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/generic/pgf/utilities/pgfrcs.code.tex
Package: pgfrcs 2013/12/20 v3.0.0 (rcs-revision 1.28)
))
Package: pgf 2013/12/18 v3.0.0 (rcs-revision 1.14)

(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/latex/pgf/basiclayer/pgfcore.sty
(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/latex/graphics/graphicx.sty
Package: graphicx 2014/10/28 v1.0g Enhanced LaTeX Graphics (DPC,SPQR)

(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/latex/graphics/keyval.sty
Package: keyval 2014/10/28 v1.15 key=value parser (DPC)
\KV@toks@=\toks15
)
(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/latex/graphics/graphics.sty
Package: graphics 2014/10/28 v1.0p Standard LaTeX Graphics (DPC,SPQR)

(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/latex/graphics/trig.sty
Package: trig 1999/03/16 v1.09 sin cos tan (DPC)
)
(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/latex/latexconfig/graphics.cfg
File: graphics.cfg 2010/04/23 v1.9 graphics configuration of TeX Live
)
Package graphics Info: Driver file: pdftex.def on input line 91.

(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/latex/pdftex-def/pdftex.def
File: pdftex.def 2011/05/27 v0.06d Graphics/color for pdfTeX

(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/generic/oberdiek/infwarerr.sty
Package: infwarerr 2010/04/08 v1.3 Providing info/warning/error messages (HO)
)
(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/generic/oberdiek/ltxcmds.sty
Package: ltxcmds 2011/11/09 v1.22 LaTeX kernel commands for general use (HO)
)
\Gread@gobject=\count87
))
\Gin@req@height=\dimen105
\Gin@req@width=\dimen106
)
(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/latex/pgf/systemlayer/pgfsys.sty
(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/generic/pgf/systemlayer/pgfsys.code.tex
Package: pgfsys 2013/11/30 v3.0.0 (rcs-revision 1.47)

(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/generic/pgf/utilities/pgfkeys.code.tex
\pgfkeys@pathtoks=\toks16
\pgfkeys@temptoks=\toks17

(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/generic/pgf/utilities/pgfkeysfiltered.code.tex
\pgfkeys@tmptoks=\toks18
))
\pgf@x=\dimen107
\pgf@y=\dimen108
\pgf@xa=\dimen109
\pgf@ya=\dimen110
\pgf@xb=\dimen111
\pgf@yb=\dimen112
\pgf@xc=\dimen113
\pgf@yc=\dimen114
\w@pgf@writea=\write3
\r@pgf@reada=\read1
\c@pgf@counta=\count88
\c@pgf@countb=\count89
\c@pgf@countc=\count90
\c@pgf@countd=\count91
\t@pgf@toka=\toks19
\t@pgf@tokb=\toks20
\t@pgf@tokc=\toks21

(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/generic/pgf/systemlayer/pgf.cfg
File: pgf.cfg 2008/05/14  (rcs-revision 1.7)
)
Driver file for pgf: pgfsys-pdftex.def

(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/generic/pgf/systemlayer/pgfsys-pdftex.def
File: pgfsys-pdftex.def 2013/07/18  (rcs-revision 1.33)

(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/generic/pgf/systemlayer/pgfsys-common-pdf.def
File: pgfsys-common-pdf.def 2013/10/10  (rcs-revision 1.13)
)))
(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/generic/pgf/systemlayer/pgfsyssoftpath.code.tex
File: pgfsyssoftpath.code.tex 2013/09/09  (rcs-revision 1.9)
\pgfsyssoftpath@smallbuffer@items=\count92
\pgfsyssoftpath@bigbuffer@items=\count93
)
(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/generic/pgf/systemlayer/pgfsysprotocol.code.tex
File: pgfsysprotocol.code.tex 2006/10/16  (rcs-revision 1.4)
))
(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/latex/xcolor/xcolor.sty
Package: xcolor 2007/01/21 v2.11 LaTeX color extensions (UK)

(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/latex/latexconfig/color.cfg
File: color.cfg 2007/01/18 v1.5 color configuration of teTeX/TeXLive
)
Package xcolor Info: Driver file: pdftex.def on input line 225.
Package xcolor Info: Model `cmy' substituted by `cmy0' on input line 1337.
Package xcolor Info: Model `hsb' substituted by `rgb' on input line 1341.
Package xcolor Info: Model `RGB' extended on input line 1353.
Package xcolor Info: Model `HTML' substituted by `rgb' on input line 1355.
Package xcolor Info: Model `Hsb' substituted by `hsb' on input line 1356.
Package xcolor Info: Model `tHsb' substituted by `hsb' on input line 1357.
Package xcolor Info: Model `HSB' substituted by `hsb' on input line 1358.
Package xcolor Info: Model `Gray' substituted by `gray' on input line 1359.
Package xcolor Info: Model `wave' substituted by `hsb' on input line 1360.
)
(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/generic/pgf/basiclayer/pgfcore.code.tex
Package: pgfcore 2010/04/11 v3.0.0 (rcs-revision 1.7)

(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/generic/pgf/math/pgfmath.code.tex
(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/generic/pgf/math/pgfmathcalc.code.tex
(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/generic/pgf/math/pgfmathutil.code.tex)
(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/generic/pgf/math/pgfmathparser.code.tex
\pgfmath@dimen=\dimen115
\pgfmath@count=\count94
\pgfmath@box=\box27
\pgfmath@toks=\toks22
\pgfmath@stack@operand=\toks23
\pgfmath@stack@operation=\toks24
)
(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/generic/pgf/math/pgfmathfunctions.code.tex
(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/generic/pgf/math/pgfmathfunctions.basic.code.tex)
(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/generic/pgf/math/pgfmathfunctions.trigonometric.code.tex)
(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/generic/pgf/math/pgfmathfunctions.random.code.tex)
(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/generic/pgf/math/pgfmathfunctions.comparison.code.tex)
(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/generic/pgf/math/pgfmathfunctions.base.code.tex)
(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/generic/pgf/math/pgfmathfunctions.round.code.tex)
(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/generic/pgf/math/pgfmathfunctions.misc.code.tex)
(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/generic/pgf/math/pgfmathfunctions.integerarithmetics.code.tex)))
(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/generic/pgf/math/pgfmathfloat.code.tex
\c@pgfmathroundto@lastzeros=\count95
))
(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/generic/pgf/basiclayer/pgfcorepoints.code.tex
File: pgfcorepoints.code.tex 2013/10/07  (rcs-revision 1.27)
\pgf@picminx=\dimen116
\pgf@picmaxx=\dimen117
\pgf@picminy=\dimen118
\pgf@picmaxy=\dimen119
\pgf@pathminx=\dimen120
\pgf@pathmaxx=\dimen121
\pgf@pathminy=\dimen122
\pgf@pathmaxy=\dimen123
\pgf@xx=\dimen124
\pgf@xy=\dimen125
\pgf@yx=\dimen126
\pgf@yy=\dimen127
\pgf@zx=\dimen128
\pgf@zy=\dimen129
)
(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/generic/pgf/basiclayer/pgfcorepathconstruct.code.tex
File: pgfcorepathconstruct.code.tex 2013/10/07  (rcs-revision 1.29)
\pgf@path@lastx=\dimen130
\pgf@path@lasty=\dimen131
)
(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/generic/pgf/basiclayer/pgfcorepathusage.code.tex
File: pgfcorepathusage.code.tex 2013/12/13  (rcs-revision 1.23)
\pgf@shorten@end@additional=\dimen132
\pgf@shorten@start@additional=\dimen133
)
(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/generic/pgf/basiclayer/pgfcorescopes.code.tex
File: pgfcorescopes.code.tex 2013/10/09  (rcs-revision 1.44)
\pgfpic=\box28
\pgf@hbox=\box29
\pgf@layerbox@main=\box30
\pgf@picture@serial@count=\count96
)
(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/generic/pgf/basiclayer/pgfcoregraphicstate.code.tex
File: pgfcoregraphicstate.code.tex 2013/09/19  (rcs-revision 1.11)
\pgflinewidth=\dimen134
)
(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/generic/pgf/basiclayer/pgfcoretransformations.code.tex
File: pgfcoretransformations.code.tex 2013/10/10  (rcs-revision 1.17)
\pgf@pt@x=\dimen135
\pgf@pt@y=\dimen136
\pgf@pt@temp=\dimen137
)
(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/generic/pgf/basiclayer/pgfcorequick.code.tex
File: pgfcorequick.code.tex 2008/10/09  (rcs-revision 1.3)
)
(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/generic/pgf/basiclayer/pgfcoreobjects.code.tex
File: pgfcoreobjects.code.tex 2006/10/11  (rcs-revision 1.2)
)
(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/generic/pgf/basiclayer/pgfcorepathprocessing.code.tex
File: pgfcorepathprocessing.code.tex 2013/09/09  (rcs-revision 1.9)
)
(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/generic/pgf/basiclayer/pgfcorearrows.code.tex
File: pgfcorearrows.code.tex 2013/11/07  (rcs-revision 1.40)
\pgfarrowsep=\dimen138
)
(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/generic/pgf/basiclayer/pgfcoreshade.code.tex
File: pgfcoreshade.code.tex 2013/07/15  (rcs-revision 1.15)
\pgf@max=\dimen139
\pgf@sys@shading@range@num=\count97
)
(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/generic/pgf/basiclayer/pgfcoreimage.code.tex
File: pgfcoreimage.code.tex 2013/07/15  (rcs-revision 1.18)

(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/generic/pgf/basiclayer/pgfcoreexternal.code.tex
File: pgfcoreexternal.code.tex 2013/07/15  (rcs-revision 1.20)
\pgfexternal@startupbox=\box31
))
(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/generic/pgf/basiclayer/pgfcorelayers.code.tex
File: pgfcorelayers.code.tex 2013/07/18  (rcs-revision 1.7)
)
(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/generic/pgf/basiclayer/pgfcoretransparency.code.tex
File: pgfcoretransparency.code.tex 2013/09/30  (rcs-revision 1.5)
)
(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/generic/pgf/basiclayer/pgfcorepatterns.code.tex
File: pgfcorepatterns.code.tex 2013/11/07  (rcs-revision 1.5)
)))
(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/generic/pgf/modules/pgfmoduleshapes.code.tex
File: pgfmoduleshapes.code.tex 2013/10/31  (rcs-revision 1.34)
\pgfnodeparttextbox=\box32
)
(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/generic/pgf/modules/pgfmoduleplot.code.tex
File: pgfmoduleplot.code.tex 2013/07/31  (rcs-revision 1.12)
)
(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/latex/pgf/compatibility/pgfcomp-version-0-65.sty
Package: pgfcomp-version-0-65 2007/07/03 v3.0.0 (rcs-revision 1.7)
\pgf@nodesepstart=\dimen140
\pgf@nodesepend=\dimen141
)
(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/latex/pgf/compatibility/pgfcomp-version-1-18.sty
Package: pgfcomp-version-1-18 2007/07/23 v3.0.0 (rcs-revision 1.1)
))
(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/latex/pgf/utilities/pgffor.sty
(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/latex/pgf/utilities/pgfkeys.sty
(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/generic/pgf/utilities/pgfkeys.code.tex))
(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/latex/pgf/math/pgfmath.sty
(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/generic/pgf/math/pgfmath.code.tex))
(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/generic/pgf/utilities/pgffor.code.tex
Package: pgffor 2013/12/13 v3.0.0 (rcs-revision 1.25)

(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/generic/pgf/math/pgfmath.code.tex)
\pgffor@iter=\dimen142
\pgffor@skip=\dimen143
\pgffor@stack=\toks25
\pgffor@toks=\toks26
))
(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/generic/pgf/frontendlayer/tikz/tikz.code.tex
Package: tikz 2013/12/13 v3.0.0 (rcs-revision 1.142)

(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/generic/pgf/libraries/pgflibraryplothandlers.code.tex
File: pgflibraryplothandlers.code.tex 2013/08/31 v3.0.0 (rcs-revision 1.20)
\pgf@plot@mark@count=\count98
\pgfplotmarksize=\dimen144
)
\tikz@lastx=\dimen145
\tikz@lasty=\dimen146
\tikz@lastxsaved=\dimen147
\tikz@lastysaved=\dimen148
\tikzleveldistance=\dimen149
\tikzsiblingdistance=\dimen150
\tikz@figbox=\box33
\tikz@figbox@bg=\box34
\tikz@tempbox=\box35
\tikz@tempbox@bg=\box36
\tikztreelevel=\count99
\tikznumberofchildren=\count100
\tikznumberofcurrentchild=\count101
\tikz@fig@count=\count102

(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/generic/pgf/modules/pgfmodulematrix.code.tex
File: pgfmodulematrix.code.tex 2013/09/17  (rcs-revision 1.8)
\pgfmatrixcurrentrow=\count103
\pgfmatrixcurrentcolumn=\count104
\pgf@matrix@numberofcolumns=\count105
)
\tikz@expandcount=\count106

(/nix/store/sw0qqwr5f5vy36pnp7cc6v42g3hl164w-texlive-combined-2015/share/texmf/
tex/generic/pgf/frontendlayer/tikz/libraries/tikzlibrarytopaths.code.tex
File: tikzlibrarytopaths.code.tex 2008/06/17 v3.0.0 (rcs-revision 1.2)
)))

! LaTeX Error: File `preview.sty' not found.

Type X to quit or <RETURN> to proceed,
or enter new name. (Default extension: sty)

Enter file name: 
! Emergency stop.
```
/cc @peti (R packages) @vcunat (TeXLive)

Apologies if I wrongly cc'd anyone.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14303
