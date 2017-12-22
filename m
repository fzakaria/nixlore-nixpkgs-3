From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnuplot_full: init with support for lua/tikz/tex
Date: Fri, 22 Dec 2017 00:36:15 +0000
Message-ID: <32957.rc158408791@nixpkgs.nixlore.dev>
In-Reply-To: <32957.patch.dac9f8b620a9@nixpkgs.nixlore.dev>
References: <32957@nixpkgs.nixlore.dev> <32957.patch.dac9f8b620a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32957#discussion_r158408791
X-GitHub-Login: orivej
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

If this setupHook is necessary for tests, then users won't be able to use `tikz` outside `nix-shell`, right? To fix this, replace the hook with makeWrapper.
