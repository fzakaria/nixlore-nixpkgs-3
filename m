From: "maxkrieger" <maxkrieger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LaTeX cards in Anki render blank
Date: Sun, 07 Apr 2019 18:41:54 +0000
Message-ID: <59091.c480618095@nixpkgs.nixlore.dev>
In-Reply-To: <59091@nixpkgs.nixlore.dev>
References: <59091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59091#issuecomment-480618095
X-GitHub-Login: maxkrieger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl Reproduction steps:
Create file `test.tex`:
```latex
\documentclass[12pt]{article}
\begin{document}
Hello world!
$Hello world!$ %math mode 
\end{document}
```
Run `latex test.tex`

Run `dvipng test.dvi`

My output:
```
This is /nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/bin/dvipng (dvipng (TeX Live)) 1.15 Copyright 2002-2015 Jan-Ake Larsson
warning: kpathsea: configuration file texmf.cnf not found in these directories: /nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/bin:/nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/bin/share/texmf-local/web2c:/nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/bin/share/texmf-dist/web2c:/nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/bin/share/texmf/web2c:/nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/bin/texmf-local/web2c:/nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/bin/texmf-dist/web2c:/nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/bin/texmf/web2c:/nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018:/nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/share/texmf-local/web2c:/nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/share/texmf-dist/web2c:/nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/share/texmf/web2c:/nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/texmf-local/web2c:/nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/texmf-dist/web2c:/nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/texmf/web2c:/nix/texmf-local/web2c:/nix/store:/nix/store/share/texmf-local/web2c:/nix/store/share/texmf-dist/web2c:/nix/store/share/texmf/web2c:/nix/store/texmf-local/web2c:/nix/store/texmf-dist/web2c:/nix/store/texmf/web2c.
/nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/bin/dvipng warning: cannot find ps2pk.map, nor psfonts.map 
kpathsea: Running mktexpk --mfmode cx --bdpi 300 --mag 1+100/300 --dpi 400 cmr12
mktexpk: Running mf-nowin -progname=mf \mode:=cx; mag:=1+100/300; nonstopmode; input cmr12
This is METAFONT, Version 2.7182818 (Web2C 2018/NixOS.org) (preloaded base=mf)


(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/cmr12.mf
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/cmbase.mf)
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/roman.mf
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/romanu.mf [65] [66] [67] [68] [69] [70] [71]
[72] [73] [74] [75] [76] [77] [78] [79] [80] [81] [82] [83] [84] [85] [86]
[87] [88] [89] [90])
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/romanl.mf [97] [98] [99] [100] [101] [102] [103]
[104] [105] [106] [107] [108] [109] [110] [111] [112] [113] [114] [115]
[116] [117] [118] [119] [120] [121] [122])
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/greeku.mf [0] [1] [2] [3] [4] [5] [6] [7] [8]
[9] [10])
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/romand.mf [48] [49] [50] [51] [52] [53] [54]
[55] [56] [57])
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/romanp.mf [36] [38] [63] [62])
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/romspl.mf [16] [17] [25] [26] [27] [28])
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/romspu.mf [29] [30] [31])
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/punct.mf [33] [60] [35] [37] [39] [40] [41]
[42] [43] [44] [46] [47] [58] [59] [61] [64] [91] [93] [96])
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/accent.mf [18] [19] [20] [21] [22] [23] [24]
[32] [94] [95] [125] [126] [127])
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/romlig.mf [11] [12] [13] [14] [15])
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/comlig.mf [34] [45] [92] [123] [124]) ) )
Font metrics written on cmr12.tfm.
Output written on cmr12.400gf (128 characters, 19540 bytes).
Transcript written on cmr12.log.
chmod: cannot access 'pk31228.tmp': No such file or directory
cmr12.400pk: No such file or directory
/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/texmf/web2c/mktexupd: /home/max/.texlive2018/texmf-var/fonts/pk/cx/public/cm/cmr12.400pk not a file.
mktexpk: /home/max/.texlive2018/texmf-var/fonts/pk/cx/public/cm/cmr12.400pk: successfully generated.
warning: kpathsea: mktexpk output `/home/max/.texlive2018/texmf-var/fonts/pk/cx/public/cm/cmr12.400pk' instead of a filename.
kpathsea: Appending font creation commands to missfont.log.
[1/nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/bin/dvipng warning: font cmr12 at 400 dpi not found, characters will be left blank /nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/bin/dvipng warning: unable to draw glyph 72, skipping /nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/bin/dvipng warning: unable to draw glyph 101, skipping /nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/bin/dvipng warning: unable to draw glyph 108, skipping /nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/bin/dvipng warning: unable to draw glyph 108, skipping /nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/bin/dvipng warning: unable to draw glyph 111, skipping /nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/bin/dvipng warning: unable to draw glyph 119, skipping /nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/bin/dvipng warning: unable to draw glyph 111, skipping /nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/bin/dvipng warning: unable to draw glyph 114, skipping /nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/bin/dvipng warning: unable to draw glyph 108, skipping /nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/bin/dvipng warning: unable to draw glyph 100, skipping /nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/bin/dvipng warning: unable to draw glyph 33, skipping 
kpathsea: Running mktexpk --mfmode cx --bdpi 300 --mag 1+100/300 --dpi 400 cmmi12
mktexpk: Running mf-nowin -progname=mf \mode:=cx; mag:=1+100/300; nonstopmode; input cmmi12
This is METAFONT, Version 2.7182818 (Web2C 2018/NixOS.org) (preloaded base=mf)


(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/cmmi12.mf
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/cmbase.mf)
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/mathit.mf
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/romanu.mf [65] [66] [67] [68] [69] [70] [71]
[72] [73] [74] [75] [76] [77] [78] [79] [80] [81] [82] [83] [84] [85] [86]
[87] [88] [89] [90])
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/itall.mf [97] [98] [99] [100] [101] [102] [103]
[104] [105] [106] [107] [108] [109] [110] [111] [112] [113] [114] [115]
[116] [117] [118] [119] [120] [121] [122])
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/greeku.mf [0] [1] [2] [3] [4] [5] [6] [7] [8]
[9] [10])
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/greekl.mf [11] [12] [13] [14] [15] [16] [17]
[18] [19] [20] [21] [22] [23] [24] [25] [26] [27] [28] [29] [30] [31] [32]
[33] [34] [35] [36] [37] [38] [39])
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/italms.mf [64] [96] [123] [124] [125] [126]
[127])
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/olddig.mf [48] [49] [50] [51] [52] [53] [54]
[55] [56] [57])
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/romms.mf [40] [41] [42] [43] [44] [45] [46]
[47] [58] [59] [60] [61] [62] [63] [91] [92] [93] [94] [95]) ) )
Font metrics written on cmmi12.tfm.
Output written on cmmi12.400gf (128 characters, 20408 bytes).
Transcript written on cmmi12.log.
chmod: cannot access 'pk31338.tmp': No such file or directory
cmmi12.400pk: No such file or directory
/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/texmf/web2c/mktexupd: /home/max/.texlive2018/texmf-var/fonts/pk/cx/public/cm/cmmi12.400pk not a file.
mktexpk: /home/max/.texlive2018/texmf-var/fonts/pk/cx/public/cm/cmmi12.400pk: successfully generated.
warning: kpathsea: mktexpk output `/home/max/.texlive2018/texmf-var/fonts/pk/cx/public/cm/cmmi12.400pk' instead of a filename.
/nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/bin/dvipng warning: font cmmi12 at 400 dpi not found, characters will be left blank /nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/bin/dvipng warning: unable to draw glyph 72, skipping /nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/bin/dvipng warning: unable to draw glyph 101, skipping /nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/bin/dvipng warning: unable to draw glyph 108, skipping /nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/bin/dvipng warning: unable to draw glyph 108, skipping /nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/bin/dvipng warning: unable to draw glyph 111, skipping /nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/bin/dvipng warning: unable to draw glyph 119, skipping /nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/bin/dvipng warning: unable to draw glyph 111, skipping /nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/bin/dvipng warning: unable to draw glyph 114, skipping /nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/bin/dvipng warning: unable to draw glyph 108, skipping /nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/bin/dvipng warning: unable to draw glyph 100, skipping 
kpathsea: Running mktexpk --mfmode cx --bdpi 300 --mag 1+100/300 --dpi 400 cmr12
mktexpk: Running mf-nowin -progname=mf \mode:=cx; mag:=1+100/300; nonstopmode; input cmr12
This is METAFONT, Version 2.7182818 (Web2C 2018/NixOS.org) (preloaded base=mf)


(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/cmr12.mf
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/cmbase.mf)
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/roman.mf
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/romanu.mf [65] [66] [67] [68] [69] [70] [71]
[72] [73] [74] [75] [76] [77] [78] [79] [80] [81] [82] [83] [84] [85] [86]
[87] [88] [89] [90])
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/romanl.mf [97] [98] [99] [100] [101] [102] [103]
[104] [105] [106] [107] [108] [109] [110] [111] [112] [113] [114] [115]
[116] [117] [118] [119] [120] [121] [122])
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/greeku.mf [0] [1] [2] [3] [4] [5] [6] [7] [8]
[9] [10])
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/romand.mf [48] [49] [50] [51] [52] [53] [54]
[55] [56] [57])
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/romanp.mf [36] [38] [63] [62])
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/romspl.mf [16] [17] [25] [26] [27] [28])
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/romspu.mf [29] [30] [31])
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/punct.mf [33] [60] [35] [37] [39] [40] [41]
[42] [43] [44] [46] [47] [58] [59] [61] [64] [91] [93] [96])
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/accent.mf [18] [19] [20] [21] [22] [23] [24]
[32] [94] [95] [125] [126] [127])
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/romlig.mf [11] [12] [13] [14] [15])
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/comlig.mf [34] [45] [92] [123] [124]) ) )
Font metrics written on cmr12.tfm.
Output written on cmr12.400gf (128 characters, 19540 bytes).
Transcript written on cmr12.log.
chmod: cannot access 'pk31450.tmp': No such file or directory
cmr12.400pk: No such file or directory
/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/texmf/web2c/mktexupd: /home/max/.texlive2018/texmf-var/fonts/pk/cx/public/cm/cmr12.400pk not a file.
mktexpk: /home/max/.texlive2018/texmf-var/fonts/pk/cx/public/cm/cmr12.400pk: successfully generated.
warning: kpathsea: mktexpk output `/home/max/.texlive2018/texmf-var/fonts/pk/cx/public/cm/cmr12.400pk' instead of a filename.
/nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/bin/dvipng warning: font cmr12 at 400 dpi not found, characters will be left blank /nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/bin/dvipng warning: unable to draw glyph 33, skipping /nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/bin/dvipng warning: unable to draw glyph 49, skipping 
kpathsea: Running mktexpk --mfmode cx --bdpi 300 --mag 1+100/300 --dpi 400 cmr12
mktexpk: Running mf-nowin -progname=mf \mode:=cx; mag:=1+100/300; nonstopmode; input cmr12
This is METAFONT, Version 2.7182818 (Web2C 2018/NixOS.org) (preloaded base=mf)


(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/cmr12.mf
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/cmbase.mf)
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/roman.mf
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/romanu.mf [65] [66] [67] [68] [69] [70] [71]
[72] [73] [74] [75] [76] [77] [78] [79] [80] [81] [82] [83] [84] [85] [86]
[87] [88] [89] [90])
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/romanl.mf [97] [98] [99] [100] [101] [102] [103]
[104] [105] [106] [107] [108] [109] [110] [111] [112] [113] [114] [115]
[116] [117] [118] [119] [120] [121] [122])
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/greeku.mf [0] [1] [2] [3] [4] [5] [6] [7] [8]
[9] [10])
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/romand.mf [48] [49] [50] [51] [52] [53] [54]
[55] [56] [57])
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/romanp.mf [36] [38] [63] [62])
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/romspl.mf [16] [17] [25] [26] [27] [28])
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/romspu.mf [29] [30] [31])
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/punct.mf [33] [60] [35] [37] [39] [40] [41]
[42] [43] [44] [46] [47] [58] [59] [61] [64] [91] [93] [96])
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/accent.mf [18] [19] [20] [21] [22] [23] [24]
[32] [94] [95] [125] [126] [127])
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/romlig.mf [11] [12] [13] [14] [15])
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/comlig.mf [34] [45] [92] [123] [124]) ) )
Font metrics written on cmr12.tfm.
Output written on cmr12.400gf (128 characters, 19540 bytes).
Transcript written on cmr12.log.
chmod: cannot access 'pk31597.tmp': No such file or directory
cmr12.400pk: No such file or directory
/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/texmf/web2c/mktexupd: /home/max/.texlive2018/texmf-var/fonts/pk/cx/public/cm/cmr12.400pk not a file.
mktexpk: /home/max/.texlive2018/texmf-var/fonts/pk/cx/public/cm/cmr12.400pk: successfully generated.
warning: kpathsea: mktexpk output `/home/max/.texlive2018/texmf-var/fonts/pk/cx/public/cm/cmr12.400pk' instead of a filename.
/nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/bin/dvipng warning: font cmr12 at 400 dpi not found, characters will be left blank /nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/bin/dvipng warning: unable to draw glyph 72, skipping /nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/bin/dvipng warning: unable to draw glyph 101, skipping /nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/bin/dvipng warning: unable to draw glyph 108, skipping /nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/bin/dvipng warning: unable to draw glyph 108, skipping /nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/bin/dvipng warning: unable to draw glyph 111, skipping /nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/bin/dvipng warning: unable to draw glyph 119, skipping /nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/bin/dvipng warning: unable to draw glyph 111, skipping /nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/bin/dvipng warning: unable to draw glyph 114, skipping /nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/bin/dvipng warning: unable to draw glyph 108, skipping /nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/bin/dvipng warning: unable to draw glyph 100, skipping /nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/bin/dvipng warning: unable to draw glyph 33, skipping 
kpathsea: Running mktexpk --mfmode cx --bdpi 300 --mag 1+100/300 --dpi 400 cmmi12
mktexpk: Running mf-nowin -progname=mf \mode:=cx; mag:=1+100/300; nonstopmode; input cmmi12
This is METAFONT, Version 2.7182818 (Web2C 2018/NixOS.org) (preloaded base=mf)


(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/cmmi12.mf
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/cmbase.mf)
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/mathit.mf
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/romanu.mf [65] [66] [67] [68] [69] [70] [71]
[72] [73] [74] [75] [76] [77] [78] [79] [80] [81] [82] [83] [84] [85] [86]
[87] [88] [89] [90])
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/itall.mf [97] [98] [99] [100] [101] [102] [103]
[104] [105] [106] [107] [108] [109] [110] [111] [112] [113] [114] [115]
[116] [117] [118] [119] [120] [121] [122])
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/greeku.mf [0] [1] [2] [3] [4] [5] [6] [7] [8]
[9] [10])
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/greekl.mf [11] [12] [13] [14] [15] [16] [17]
[18] [19] [20] [21] [22] [23] [24] [25] [26] [27] [28] [29] [30] [31] [32]
[33] [34] [35] [36] [37] [38] [39])
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/italms.mf [64] [96] [123] [124] [125] [126]
[127])
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/olddig.mf [48] [49] [50] [51] [52] [53] [54]
[55] [56] [57])
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/romms.mf [40] [41] [42] [43] [44] [45] [46]
[47] [58] [59] [60] [61] [62] [63] [91] [92] [93] [94] [95]) ) )
Font metrics written on cmmi12.tfm.
Output written on cmmi12.400gf (128 characters, 20408 bytes).
Transcript written on cmmi12.log.
chmod: cannot access 'pk31707.tmp': No such file or directory
cmmi12.400pk: No such file or directory
/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/texmf/web2c/mktexupd: /home/max/.texlive2018/texmf-var/fonts/pk/cx/public/cm/cmmi12.400pk not a file.
mktexpk: /home/max/.texlive2018/texmf-var/fonts/pk/cx/public/cm/cmmi12.400pk: successfully generated.
warning: kpathsea: mktexpk output `/home/max/.texlive2018/texmf-var/fonts/pk/cx/public/cm/cmmi12.400pk' instead of a filename.
/nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/bin/dvipng warning: font cmmi12 at 400 dpi not found, characters will be left blank /nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/bin/dvipng warning: unable to draw glyph 72, skipping /nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/bin/dvipng warning: unable to draw glyph 101, skipping /nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/bin/dvipng warning: unable to draw glyph 108, skipping /nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/bin/dvipng warning: unable to draw glyph 108, skipping /nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/bin/dvipng warning: unable to draw glyph 111, skipping /nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/bin/dvipng warning: unable to draw glyph 119, skipping /nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/bin/dvipng warning: unable to draw glyph 111, skipping /nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/bin/dvipng warning: unable to draw glyph 114, skipping /nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/bin/dvipng warning: unable to draw glyph 108, skipping /nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/bin/dvipng warning: unable to draw glyph 100, skipping 
kpathsea: Running mktexpk --mfmode cx --bdpi 300 --mag 1+100/300 --dpi 400 cmr12
mktexpk: Running mf-nowin -progname=mf \mode:=cx; mag:=1+100/300; nonstopmode; input cmr12
This is METAFONT, Version 2.7182818 (Web2C 2018/NixOS.org) (preloaded base=mf)


(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/cmr12.mf
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/cmbase.mf)
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/roman.mf
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/romanu.mf [65] [66] [67] [68] [69] [70] [71]
[72] [73] [74] [75] [76] [77] [78] [79] [80] [81] [82] [83] [84] [85] [86]
[87] [88] [89] [90])
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/romanl.mf [97] [98] [99] [100] [101] [102] [103]
[104] [105] [106] [107] [108] [109] [110] [111] [112] [113] [114] [115]
[116] [117] [118] [119] [120] [121] [122])
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/greeku.mf [0] [1] [2] [3] [4] [5] [6] [7] [8]
[9] [10])
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/romand.mf [48] [49] [50] [51] [52] [53] [54]
[55] [56] [57])
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/romanp.mf [36] [38] [63] [62])
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/romspl.mf [16] [17] [25] [26] [27] [28])
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/romspu.mf [29] [30] [31])
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/punct.mf [33] [60] [35] [37] [39] [40] [41]
[42] [43] [44] [46] [47] [58] [59] [61] [64] [91] [93] [96])
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/accent.mf [18] [19] [20] [21] [22] [23] [24]
[32] [94] [95] [125] [126] [127])
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/romlig.mf [11] [12] [13] [14] [15])
(/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/t
exmf/fonts/source/public/cm/comlig.mf [34] [45] [92] [123] [124]) ) )
Font metrics written on cmr12.tfm.
Output written on cmr12.400gf (128 characters, 19540 bytes).
Transcript written on cmr12.log.
chmod: cannot access 'pk31817.tmp': No such file or directory
cmr12.400pk: No such file or directory
/nix/store/xy7zzh0ml3jb6bcdlmxnaiz41xcqh7as-texlive-combined-full-2018/share/texmf/web2c/mktexupd: /home/max/.texlive2018/texmf-var/fonts/pk/cx/public/cm/cmr12.400pk not a file.
mktexpk: /home/max/.texlive2018/texmf-var/fonts/pk/cx/public/cm/cmr12.400pk: successfully generated.
warning: kpathsea: mktexpk output `/home/max/.texlive2018/texmf-var/fonts/pk/cx/public/cm/cmr12.400pk' instead of a filename.
/nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/bin/dvipng warning: font cmr12 at 400 dpi not found, characters will be left blank /nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/bin/dvipng warning: unable to draw glyph 33, skipping /nix/store/5iwss8s180ly8j21l2l1ci7myx48zwqs-texlive-dvipng.bin-2018/bin/dvipng warning: unable to draw glyph 49, skipping ] 
```

`test1.png`: https://user-images.githubusercontent.com/2660634/55688121-2af6a980-5943-11e9-9901-f0373377517f.png

In contrast, note the output of `pdflatex test.tex`:
[test.pdf](https://github.com/NixOS/nixpkgs/files/3051927/test.pdf)
