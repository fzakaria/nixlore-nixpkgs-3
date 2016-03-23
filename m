From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: TeXLive: LaTeX document using newtxtext package fails compilation
Date: Wed, 23 Mar 2016 13:44:52 +0000
Message-ID: <14157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14157
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compilation of LaTeX documents using the `newtxtext` LaTeX package fails because of font issues.

For instance, the LaTeX document `test.tex` below does not compile.

``` latex
\documentclass[a4paper]{article}

\usepackage[utf8]{inputenc}
\usepackage[T1]{fontenc}
\usepackage{newtxtext}

\begin{document}

Hello, world!

\end{document}
```

```
$ pdflatex test
[...]
(/nix/store/dp1nnj98fbwvf9zdfm4424np34f8ilcd-texlive-combined-2015/share/texmf/
tex/latex/base/ts1cmr.fd) [1{/nix/store/dp1nnj98fbwvf9zdfm4424np34f8ilcd-texliv
e-combined-2015/share/texmf/fonts/map/pdftex/updmap/pdftex.map}] (./test.aux) )

kpathsea: Running mktexpk --mfmode / --bdpi 600 --mag 1+0/600 --dpi 600 ntx-Regular-tlf-t1
mktexpk: don't know how to create bitmap font for ntx-Regular-tlf-t1.
mktexpk: perhaps ntx-Regular-tlf-t1 is missing from the map file.
kpathsea: Appending font creation commands to missfont.log.

!pdfTeX error: /run/current-system/sw/bin/pdflatex (file ntx-Regular-tlf-t1): F
ont ntx-Regular-tlf-t1 at 600 not found
 ==> Fatal error occurred, no output PDF file produced!
```

In my unstable NixOS system configuration I have:

``` nix
  environment.systemPackages = with pkgs; [
    ( texlive.combine {
        inherit (texlive) scheme-full ;
    } )
    # other packages
  ];
```

cc @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14157
