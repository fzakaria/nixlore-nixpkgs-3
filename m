From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Xelatex does not find some fonts
Date: Thu, 26 Apr 2018 18:11:04 +0000
Message-ID: <39567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39567
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When compiling a document which uses the `iwona` font and package with `xelatex`, `xelatex` complains it cannot find the font.

### Steps to reproduce
```
$ cat test.tex
\documentclass{article}
\usepackage{iwona}

\begin{document}
This is a test.

\end{document}
$ pdflatex test.tex
This is pdfTeX, Version 3.14159265-2.6-1.40.18 (TeX Live 2017/NixOS.org) (preloaded format=pdflatex)
 restricted \write18 enabled.
entering extended mode
(./test.tex
LaTeX2e <2017-04-15>
Babel <3.14> and hyphenation patterns for 87 language(s) loaded.

(/nix/store/bi0bfz69vsadzzx3pkz7k4yr214yxbha-texlive-combined-full-2017/share/t
exmf/tex/latex/base/article.cls
Document Class: article 2014/09/29 v1.4h Standard LaTeX document class

(/nix/store/bi0bfz69vsadzzx3pkz7k4yr214yxbha-texlive-combined-full-2017/share/t
exmf/tex/latex/base/size10.clo))
(/nix/store/bi0bfz69vsadzzx3pkz7k4yr214yxbha-texlive-combined-full-2017/share/t
exmf/tex/latex/iwona/iwona.sty) (./test.aux)
(/nix/store/bi0bfz69vsadzzx3pkz7k4yr214yxbha-texlive-combined-full-2017/share/t
exmf/tex/latex/iwona/ot1iwona.fd) [1{/nix/store/bi0bfz69vsadzzx3pkz7k4yr214yxbh
a-texlive-combined-full-2017/share/texmf/fonts/map/pdftex/updmap/pdftex.map}]
(./test.aux) ){/nix/store/bi0bfz69vsadzzx3pkz7k4yr214yxbha-texlive-combined-ful
l-2017/share/texmf/fonts/enc/dvips/iwona/rm-iwona.enc}</nix/store/bi0bfz69vsadz
zx3pkz7k4yr214yxbha-texlive-combined-full-2017/share/texmf/fonts/type1/nowacki/
iwona/iwonar.pfb>
Output written on test.pdf (1 page, 22044 bytes).
Transcript written on test.log.
$ xelatex test.tex
This is XeTeX, Version 3.14159265-2.6-0.99998 (Web2C 2017/NixOS.org) (preloaded format=xelatex)
 restricted \write18 enabled.
entering extended mode
(./test.tex
LaTeX2e <2017-04-15>
Babel <3.14> and hyphenation patterns for 87 language(s) loaded.

(/nix/store/bi0bfz69vsadzzx3pkz7k4yr214yxbha-texlive-combined-full-2017/share/t
exmf/tex/latex/base/article.cls
Document Class: article 2014/09/29 v1.4h Standard LaTeX document class

(/nix/store/bi0bfz69vsadzzx3pkz7k4yr214yxbha-texlive-combined-full-2017/share/t
exmf/tex/latex/base/size10.clo))
(/nix/store/bi0bfz69vsadzzx3pkz7k4yr214yxbha-texlive-combined-full-2017/share/t
exmf/tex/latex/iwona/iwona.sty) (./test.aux)

LaTeX Font Warning: Font shape `TU/iwona/m/n' undefined
(Font)              using `TU/lmr/m/n' instead on input line 4.

[1] (./test.aux)

LaTeX Font Warning: Some font shapes were not available, defaults substituted.

 )
(see the transcript file for additional information)
Output written on test.pdf (1 page).
Transcript written on test.log.
```
So `pdflatex` can find the font for `iwona` but not `xelatex`.

## Technical details
- system: `"x86_64-linux"`
 - host os: `Linux 4.9.93, NixOS, 18.03.132006.6ba9b9c9fa2 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos-18.03.132006.6ba9b9c9fa2, nixos-stable-17.09.3194.edf1079d43f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39567
