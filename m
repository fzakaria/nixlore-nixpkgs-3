From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnuplot_full: init with support for lua/tikz/tex
Date: Fri, 22 Dec 2017 19:16:49 +0000
Message-ID: <32957.rc158545501@nixpkgs.nixlore.dev>
In-Reply-To: <32957.rc158408791@nixpkgs.nixlore.dev>
References: <32957@nixpkgs.nixlore.dev> <32957.rc158408791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32957#discussion_r158545501
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/gnuplot/default.nix b/pkgs/tools/graphics/gnuplot/default.nix
> @@ -58,6 +62,9 @@ stdenv.mkDerivation rec {
>  
>    enableParallelBuilding = true;
>  
> +  # Set TEXINPUTS to include us
> +  setupHook = lib.optionalString (withTeXLive) ./setup-hook.sh;

gnuplot does not invoke tex-- and so setting TEXINPUTS in the tex we pass it doesn't help.  Honestly I'm not entirely sure what purpose passing tex as a `buildInput` does, I'm not sure it's used at runtime.

The workflow is instead that gnuplot, when using the tikz terminal, generates output that is "incomplete" and needs gnuplot's generated files to be properly build using texlive.
So when the user includes this output in a document (`tikz-pdf` generates a basic example of this) the `tex` used needs to know how to find these pieces, hence the setup-hook.
If a wrapper were used, it would need to wrap tex or something, I think.

`tikz-plot` doesn't need any tex bits, or TEXINPUTS to be set, but rather it's that TEXINPUTS is how the `tex` in `tikz-pdf` knows to resolve the gnuplot tikz package/extensions.

At first I wanted to do something like:

```nix
texlive.combine { inherit (texlive) scheme-small; inherit gnuplot_full; }
```
For this purpose (the tex in `tikz-pdf`, not input to `gnuplot` build) which maybe would remove the need for the setup-hook and should work outside of nix-shell ... if it evaluated O:).

Unfortunately that's not really how `texlive.combiine` is meant to work, so instead of faking a texlive package for gnuplot or something I went the setup-hook route.

Make sense?
