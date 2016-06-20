From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: siunitx in latex is broken
Date: Mon, 20 Jun 2016 17:15:32 +0000
Message-ID: <16366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16366
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`siunitx` in latex is broken (possible not `siunitx`, but `expl3` or even latex itself)
```
This is pdfTeX, Version 3.14159265-2.6-1.40.16 (TeX Live 2015/NixOS.org) (preloaded format=latex)
 restricted \write18 enabled.
entering extended mode
(./repro.tex
LaTeX2e <2014/05/01>
Babel <3.9l> and hyphenation patterns for 81 languages loaded.

(/nix/store/pr51dz57j6jd22jd8z54yb6jrclvdvfq-texlive-combined-full-2015/share/t
exmf/tex/latex/base/article.cls
Document Class: article 2014/09/29 v1.4h Standard LaTeX document class

(/nix/store/pr51dz57j6jd22jd8z54yb6jrclvdvfq-texlive-combined-full-2015/share/t
exmf/tex/latex/base/size10.clo))
(/nix/store/pr51dz57j6jd22jd8z54yb6jrclvdvfq-texlive-combined-full-2015/share/t
exmf/tex/latex/siunitx/siunitx.sty
(/nix/store/pr51dz57j6jd22jd8z54yb6jrclvdvfq-texlive-combined-full-2015/share/t
exmf/tex/latex/l3kernel/expl3.sty
(/nix/store/pr51dz57j6jd22jd8z54yb6jrclvdvfq-texlive-combined-full-2015/share/t
exmf/tex/latex/l3kernel/expl3-code.tex
(/nix/store/pr51dz57j6jd22jd8z54yb6jrclvdvfq-texlive-combined-full-2015/share/t
exmf/tex/latex/etex-pkg/etex.sty))
(/nix/store/pr51dz57j6jd22jd8z54yb6jrclvdvfq-texlive-combined-full-2015/share/t
exmf/tex/latex/l3kernel/l3unicode-data.def)
(/nix/store/pr51dz57j6jd22jd8z54yb6jrclvdvfq-texlive-combined-full-2015/share/t
exmf/tex/latex/l3kernel/l3dvips.def))

LaTeX Warning: You have requested, on input line 16, version
               `2015/09/11' of package expl3,
               but only version
               `2015/03/01 v5547 L3 programming layer (loader) '
               is available.


(/nix/store/pr51dz57j6jd22jd8z54yb6jrclvdvfq-texlive-combined-full-2015/share/t
exmf/tex/latex/l3packages/xparse/xparse.sty)

! Package siunitx Error: Support package expl3 too old
```
### Steps to reproduce
``` tex
\documentclass{article}
\usepackage{siunitx}
\begin{document}
foo
\end{document}
```
Then executing `latex repro.tex`  produce message above
## Technical details

nixos-version == 16.09.git.fd768f2 (Flounder)
(master built from yesterday's snapshot)

Also I know at lest one person who hit similiar problem on unstable (will ask him to reproduce and confirm).

PS summoning @vcunat  to thread

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16366
