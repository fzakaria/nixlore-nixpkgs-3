From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dvipng non-functional on master
Date: Fri, 13 Dec 2019 14:37:12 +0000
Message-ID: <75605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75605
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

`dvipng` fails on master (in all cases?) when it shouldn't. Seems to be related to it not finding certain (or any?) packages.

**To Reproduce**
Steps to reproduce the behavior:
1. Create a test file:
```
cat >test.tex <<EOF
\documentclass[12pt]{article}
\begin{document}
Hello world!
\$Hello world!\$ %math mode
\end{document}
EOF
```
2. `nix-shell --pure -I nixpkgs=$HOME/src/nix/nixpkgs -p pkgs.texlive.combined.scheme-medium --run "latex test.tex && dvipng test.dvi"`

The output is as follows:
```
This is pdfTeX, Version 3.14159265-2.6-1.40.20 (TeX Live 2019/NixOS.org) (preloaded format=latex)
 restricted \write18 enabled.
entering extended mode
(./test.tex
LaTeX2e <2019-10-01> patch level 1

(/nix/store/f67b4azq39527pmryqhghyg7mgb6071n-texlive-combined-medium-2019/share
/texmf/tex/latex/base/article.cls
Document Class: article 2019/08/27 v1.4j Standard LaTeX document class

(/nix/store/f67b4azq39527pmryqhghyg7mgb6071n-texlive-combined-medium-2019/share
/texmf/tex/latex/base/size12.clo))
No file test.aux.
[1] (./test.aux) )
Output written on test.dvi (1 page, 308 bytes).
Transcript written on test.log.
This is /nix/store/kpsfsj40k59cgfbrggxpmwszw9b0mfdn-texlive-dvipng.bin-2019/bin/dvipng 1.16 Copyright 2002-2015, 2019 Jan-Ake Larsson
warning: kpathsea: configuration file texmf.cnf not found in these directories: /nix/store/kpsfsj40k59cgfbrggxpmwszw9b0mfdn-texlive-dvipng.bin-2019/bin:/nix/store/kpsfsj40k59cgfbrggxpmwszw9b0mfdn-texlive-dvipng.bin-2019/bin/share/texmf-local/web2c:/nix/store/kpsfsj40k59cgfbrggxpmwszw9b0mfdn-texlive-dvipng.bin-2019/bin/share/texmf-dist/web2c:/nix/store/kpsfsj40k59cgfbrggxpmwszw9b0mfdn-texlive-dvipng.bin-2019/bin/share/texmf/web2c:/nix/store/kpsfsj40k59cgfbrggxpmwszw9b0mfdn-texlive-dvipng.bin-2019/bin/texmf-local/web2c:/nix/store/kpsfsj40k59cgfbrggxpmwszw9b0mfdn-texlive-dvipng.bin-2019/bin/texmf-dist/web2c:/nix/store/kpsfsj40k59cgfbrggxpmwszw9b0mfdn-texlive-dvipng.bin-2019/bin/texmf/web2c:/nix/store/kpsfsj40k59cgfbrggxpmwszw9b0mfdn-texlive-dvipng.bin-2019:/nix/store/kpsfsj40k59cgfbrggxpmwszw9b0mfdn-texlive-dvipng.bin-2019/share/texmf-local/web2c:/nix/store/kpsfsj40k59cgfbrggxpmwszw9b0mfdn-texlive-dvipng.bin-2019/share/texmf-dist/web2c:/nix/store/kpsfsj40k59cgfbrggxpmwszw9b0mfdn-texlive-dvipng.bin-2019/share/texmf/web2c:/nix/store/kpsfsj40k59cgfbrggxpmwszw9b0mfdn-texlive-dvipng.bin-2019/texmf-local/web2c:/nix/store/kpsfsj40k59cgfbrggxpmwszw9b0mfdn-texlive-dvipng.bin-2019/texmf-dist/web2c:/nix/store/kpsfsj40k59cgfbrggxpmwszw9b0mfdn-texlive-dvipng.bin-2019/texmf/web2c:/nix/texmf-local/web2c:/nix/store:/nix/store/share/texmf-local/web2c:/nix/store/share/texmf-dist/web2c:/nix/store/share/texmf/web2c:/nix/store/texmf-local/web2c:/nix/store/texmf-dist/web2c:/nix/store/texmf/web2c.
/nix/store/kpsfsj40k59cgfbrggxpmwszw9b0mfdn-texlive-dvipng.bin-2019/bin/dvipng warning: cannot find ps2pk.map, nor psfonts.map 
kpathsea: Running mktexpk --mfmode cx --bdpi 300 --mag 1+100/300 --dpi 400 cmr12
mktexpk: Running mf-nowin -progname=mf \mode:=cx; mag:=1+100/300; nonstopmode; input cmr12
This is METAFONT, Version 2.7182818 (Web2C 2019/NixOS.org) (preloaded base=mf)


(/nix/store/f67b4azq39527pmryqhghyg7mgb6071n-texlive-combined-medium-2019/share
/texmf/fonts/source/public/cm/cmr12.mf
(/nix/store/f67b4azq39527pmryqhghyg7mgb6071n-texlive-combined-medium-2019/share
/texmf/fonts/source/public/cm/cmbase.mf)
(/nix/store/f67b4azq39527pmryqhghyg7mgb6071n-texlive-combined-medium-2019/share
/texmf/fonts/source/public/cm/roman.mf
(/nix/store/f67b4azq39527pmryqhghyg7mgb6071n-texlive-combined-medium-2019/share
/texmf/fonts/source/public/cm/romanu.mf [65] [66] [67] [68] [69] [70] [71]
[72] [73] [74] [75] [76] [77] [78] [79] [80] [81] [82] [83] [84] [85] [86]
[87] [88] [89] [90])
(/nix/store/f67b4azq39527pmryqhghyg7mgb6071n-texlive-combined-medium-2019/share
/texmf/fonts/source/public/cm/romanl.mf [97] [98] [99] [100] [101] [102]
[103] [104] [105] [106] [107] [108] [109] [110] [111] [112] [113] [114]
[115] [116] [117] [118] [119] [120] [121] [122])
(/nix/store/f67b4azq39527pmryqhghyg7mgb6071n-texlive-combined-medium-2019/share
/texmf/fonts/source/public/cm/greeku.mf [0] [1] [2] [3] [4] [5] [6] [7]
[8] [9] [10])
(/nix/store/f67b4azq39527pmryqhghyg7mgb6071n-texlive-combined-medium-2019/share
/texmf/fonts/source/public/cm/romand.mf [48] [49] [50] [51] [52] [53] [54]
[55] [56] [57])
(/nix/store/f67b4azq39527pmryqhghyg7mgb6071n-texlive-combined-medium-2019/share
/texmf/fonts/source/public/cm/romanp.mf [36] [38] [63] [62])
(/nix/store/f67b4azq39527pmryqhghyg7mgb6071n-texlive-combined-medium-2019/share
/texmf/fonts/source/public/cm/romspl.mf [16] [17] [25] [26] [27] [28])
(/nix/store/f67b4azq39527pmryqhghyg7mgb6071n-texlive-combined-medium-2019/share
/texmf/fonts/source/public/cm/romspu.mf [29] [30] [31])
(/nix/store/f67b4azq39527pmryqhghyg7mgb6071n-texlive-combined-medium-2019/share
/texmf/fonts/source/public/cm/punct.mf [33] [60] [35] [37] [39] [40] [41]
[42] [43] [44] [46] [47] [58] [59] [61] [64] [91] [93] [96])
(/nix/store/f67b4azq39527pmryqhghyg7mgb6071n-texlive-combined-medium-2019/share
/texmf/fonts/source/public/cm/accent.mf [18] [19] [20] [21] [22] [23] [24]
[32] [94] [95] [125] [126] [127])
(/nix/store/f67b4azq39527pmryqhghyg7mgb6071n-texlive-combined-medium-2019/share
/texmf/fonts/source/public/cm/romlig.mf [11] [12] [13] [14] [15])
(/nix/store/f67b4azq39527pmryqhghyg7mgb6071n-texlive-combined-medium-2019/share
/texmf/fonts/source/public/cm/comlig.mf [34] [45] [92] [123] [124]) ) )
Font metrics written on cmr12.tfm.
Output written on cmr12.400gf (128 characters, 19540 bytes).
Transcript written on cmr12.log.
mktexpk: /home/lukas/.texlive2019/texmf-var/fonts/pk/cx/public/cm/cmr12.400pk: successfully generated.
[1
/nix/store/kpsfsj40k59cgfbrggxpmwszw9b0mfdn-texlive-dvipng.bin-2019/bin/dvipng: Fatal error, PK file /home/lukas/.texlive2019/texmf-var/fonts/pk/cx/public/cm/cmr12.400pk ends prematurely
```
Also reproducable with `scheme-full`.

**Expected behavior**

`dvipng` succeeds and creates a `test.png` file.

**Metadata**

Tested on `4974c6fd23787c36094427b11dba554cc035b545` of nixpkgs master.

Works on `release-19.09` according @veprbl.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75605
