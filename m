From: "sid-kap" <sid-kap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: runLaTeX not working
Date: Sat, 27 Jan 2018 22:13:44 +0000
Message-ID: <34346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34346
X-GitHub-Login: sid-kap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm getting the following error when trying to build a simple LaTeX file:
```
these derivations will be built:
  /nix/store/yqy4xq55hsxywskhq0g6nwp241f4syi3-doc.drv
building path(s) ‘/nix/store/8drirgrdl53kls83sisrszir7x43512p-doc’

PASS 1...

LATEX ERROR (LAST LOG LINES SHOWN):
This is pdfTeX, Version 3.14159265-2.6-1.40.18 (TeX Live 2017/NixOS.org) (preloaded format=pdflatex)
 restricted \write18 enabled.
entering extended mode
(./test.tex
LaTeX2e <2017-04-15>
Babel <3.14> and hyphenation patterns for 3 language(s) loaded.
(/nix/store/j4qmzy60rz16kp7d3g8zjc4r1l3w9fab-texlive-combined-2017/share/texmf/tex/latex/base/article.cls
Document Class: article 2014/09/29 v1.4h Standard LaTeX document class
(/nix/store/j4qmzy60rz16kp7d3g8zjc4r1l3w9fab-texlive-combined-2017/share/texmf/tex/latex/base/size12.clo))
No file test.aux.
[1{/nix/store/j4qmzy60rz16kp7d3g8zjc4r1l3w9fab-texlive-combined-2017/share/texmf/fonts/map/pdftex/updmap/pdftex.map}] (./test.aux) )
!pdfTeX error: /nix/store/j4qmzy60rz16kp7d3g8zjc4r1l3w9fab-texlive-combined-2017/bin/pdflatex (file cmr12.pfb): cannot open Type 1 font file for reading
 ==> Fatal error occurred, no output PDF file produced!
builder for ‘/nix/store/yqy4xq55hsxywskhq0g6nwp241f4syi3-doc.drv’ failed with exit code 1
error: build of ‘/nix/store/yqy4xq55hsxywskhq0g6nwp241f4syi3-doc.drv’ failed
```
### Steps to reproduce

test.tex contains:
```latex
\documentclass[12pt]{article}
\begin{document}
Hello.
\end{document} 
```
default.nix contains:
```
let
pkgs = import <nixpkgs> {};
in
  pkgs.texFunctions.runLaTeX {
    rootFile = ./test.tex;
  }
```
Run `nix-build`.

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.10, NixOS, 18.03pre124015.f59a0f7f1a6 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(sidharth): `""`
 - channels(root): `"nixos-18.03pre124015.f59a0f7f1a6"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34346
