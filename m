From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?texlive.pdfpages_don=E2=80=99t_work_with_LuaTeX_(and_*do*_with_?= =?utf-8?q?pdflatex/xelatex)?=
Date: Sun, 12 Jun 2016 20:00:13 +0000
Message-ID: <16193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16193
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When using the `pdfpages` package and compiling with LuaTeX, I’m getting an error about `pdfpages` requiring at least pdfTeX version 1.00.

However, when you run `pdflatex main.tex` or `xelatex main.tex` below, instead, everything works as expected.
### Steps to reproduce

```
% cd $(mktemp -d)
% nix-shell --pure -p 'texlive.combine { inherit (texlive) scheme-small luatex pdfpages; }'
$ echo '\documentclass{article}\usepackage{pdfpages}\begin{document}\end{document}' > main.tex
$ lualatex main.tex
This is LuaTeX, Version beta-0.80.0 (Web2C 2015/NixOS.org) (rev 5238)
[…]
(/nix/store/hxd8khl8wplajji6x66zhrv4b5yggd1r-texlive-combined-2015/share/texmf/
tex/latex/pdfpages/pppdftex.def

! Package pdfpages Error: Package pdfpages requires at least
(pdfpages)                pdfTeX version 1.00.

[…]

l.38          {Update your TeX distribution.}

? X
[…]
(1)$
```
## Technical details
- System: 16.09pre84674.fbde3a7 (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.09pre84674.fbde3a7"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16193
