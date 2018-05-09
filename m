From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] Fix taffybar
Date: Wed, 09 May 2018 18:03:47 +0000
Message-ID: <40186.rc187126558@nixpkgs.nixlore.dev>
In-Reply-To: <40186.patch.76f629ee1def@nixpkgs.nixlore.dev>
References: <40186@nixpkgs.nixlore.dev> <40186.patch.76f629ee1def@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40186#discussion_r187126558
X-GitHub-Login: peti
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

I think it's a bad idea to set `LD_LIBRARY_PATHS` in the generic builder. The `haskell-gi` build is supposed to fail, honestly, because upstream calls their doctest suite with incorrect flags. I don't want us to add kludges to our code so that their broken code can succeed. The proper solution is to fix the `haskell-gi` build. I've committed 3e05301c94d72979da3c5f304196c7dd01f76a15 to accomplish that until a new release comes out.
