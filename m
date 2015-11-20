From: "svenkeidel" <svenkeidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to find Latex packages with the new TexLive integration in nix.
Date: Fri, 20 Nov 2015 12:44:22 +0000
Message-ID: <11170.c158388606@nixpkgs.nixlore.dev>
In-Reply-To: <11170@nixpkgs.nixlore.dev>
References: <11170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11170#issuecomment-158388606
X-GitHub-Login: svenkeidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tried pgf:

``` nix
pkgs.texFunctions.runLaTeX {
  rootFile = ./example.tex;
  packages = [
    (pkgs.texlive.combine {
      inherit (pkgs.texlive) scheme-small pgf;
    })
  ];
}
```

``` tex
\documentclass{minimal}
\usepackage{pgf}
\begin{document}
\end{document}
```

But `\usepackage{tikz}` still does not work.
