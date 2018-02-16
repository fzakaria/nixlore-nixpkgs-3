From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tex-gyre: init at ~2.005
Date: Fri, 16 Feb 2018 19:34:44 +0000
Message-ID: <35028.c366336616@nixpkgs.nixlore.dev>
In-Reply-To: <35028@nixpkgs.nixlore.dev>
References: <35028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35028#issuecomment-366336616
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
{ nixpkgs ? (import <nixpkgs> {}) }:

with nixpkgs;
let
  tex-deps = {
    inherit (texlive) collection-bibtexextra collection-latexextra latexmk scheme-small tex-gyre-math;
  };

  src = writeText "thesis" ''
    \documentclass{fithesis3}
    \thesissetup{
      date = \the\year/\the\month/\the\day,
    }
    \begin{document}
      Test
    \end{document}
  '';

  buildPhase = ''
    latexmk -xelatex -shell-escape -view=pdf "${src}"
    install -Dt $out *-thesis.pdf
  '';

in {
  bad = runCommandNoCC "thesis-bad" {
    # TeX Gyre Pagella from texlive.tex-gyre is not recognized
    buildInputs = [ (texlive.combine (tex-deps // { inherit (texlive) tex-gyre; })) ];
  } buildPhase;

  good = runCommandNoCC "thesis-good" {
    buildInputs = [ (texlive.combine tex-deps) ];

    # Using OTF font from the pull request works
    FONTCONFIG_FILE = makeFontsConf { fontDirectories = [ tex-gyre.pagella ]; };
  } buildPhase;
}
```
```ShellSession
$ nix-build tex-gyre.nix -A good
[…]
Latexmk: All targets (3bpbqyzchjg759snvaz5zr8dhjy162gz-thesis.pdf 3bpbqyzchjg759snvaz5zr8dhjy162gz-thesis.xdv) are up-to-date
$ nix-build tex-gyre.nix -A bad
[…]
tex/latex/unicode-math/unicode-math-table.tex)))kpathsea:make_tex: Invalid fontname `TeX Gyre Pagella', contains ' '


!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
! fontspec error: "font-not-found"
!
! The font "TeX Gyre Pagella" cannot be found.
!
! See the fontspec documentation for further information.
!
! For immediate help type H <return>.
!...............................................

l.116 ...mainfont[Ligatures=TeX]{TeX Gyre Pagella}

?
! Emergency stop.
!...............................................

l.116 ...mainfont[Ligatures=TeX]{TeX Gyre Pagella}

No pages of output.
Transcript written on 3bpbqyzchjg759snvaz5zr8dhjy162gz-thesis.log.
Collected error summary (may duplicate other messages):
  xelatex: Command for 'xelatex' gave return code 1
      Refer to '3bpbqyzchjg759snvaz5zr8dhjy162gz-thesis.log' for details
Latexmk: Use the -f option to force complete processing,
 unless error was exceeding maximum runs of latex/pdflatex.
=== TeX engine is 'XeTeX'
Latexmk: Errors, so I did not complete making targets
```
