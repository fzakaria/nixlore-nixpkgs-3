From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] Fix taffybar
Date: Tue, 08 May 2018 21:10:28 +0000
Message-ID: <40186.rc186868829@nixpkgs.nixlore.dev>
In-Reply-To: <40186.patch.76f629ee1def@nixpkgs.nixlore.dev>
References: <40186@nixpkgs.nixlore.dev> <40186.patch.76f629ee1def@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40186#discussion_r186868829
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -214,6 +214,10 @@ stdenv.mkDerivation ({
>  
>    LANG = "en_US.UTF-8";         # GHC needs the locale configured during the Haddock phase.
>  
> +  # XXX: workaround for https://ghc.haskell.org/trac/ghc/ticket/11042.
> +  LD_LIBRARY_PATH = stdenv.lib.makeLibraryPath (stdenv.lib.filter (x: x != null) systemBuildInputs);
> +                    # ^^^ Internally uses `getOutput "lib"` (equiv. to getLib)

Is this comment is pointing out the definition of the function or is it something special?
