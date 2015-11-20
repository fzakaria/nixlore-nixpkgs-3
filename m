From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to find Latex packages with the new TexLive integration in nix.
Date: Fri, 20 Nov 2015 13:27:20 +0000
Message-ID: <11170.c158403136@nixpkgs.nixlore.dev>
In-Reply-To: <11170@nixpkgs.nixlore.dev>
References: <11170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11170#issuecomment-158403136
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The file lives in `share/texmf-dist/tex/latex/pgf/frontendlayer/tikz.sty`, which is definitely part of the `pgf` package. The fact that your build won't succeed seems related to the `runLaTeX` function rather than LaTeX itself, i.e. the following command translates your `example.tex` file just fine:

```
nix-shell --pure -p "texlive.combine { inherit (pkgs.texlive) scheme-small pgf; }" --run "pdflatex example.tex"
```
