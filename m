From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv: enable __structuredAttrs
Date: Sun, 24 Nov 2019 18:13:07 +0000
Message-ID: <72074.rc349938043@nixpkgs.nixlore.dev>
In-Reply-To: <72074.rc349937159@nixpkgs.nixlore.dev>
References: <72074@nixpkgs.nixlore.dev> <72074.rc349937159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72074#discussion_r349938043
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/8/default.nix b/pkgs/development/compilers/gcc/8/default.nix
> @@ -223,56 +220,19 @@ stdenv.mkDerivation ({
> [...]
> -  # Setting $CPATH and $LIBRARY_PATH to make sure both `gcc' and `xgcc' find the
> -  # library headers and binaries, regarless of the language being compiled.
> -  #
> -  # Likewise, the LTO code doesn't find zlib.
> -  #
> -  # Cross-compiling, we need gcc not to read ./specs in order to build the g++
> -  # compiler (after the specs for the cross-gcc are created). Having
> -  # LIBRARY_PATH= makes gcc read the specs from ., and the build breaks.

should be in the `env` attrs
