From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] haskell infra: Fix cross compilation to work with new system
Date: Sat, 24 Jun 2017 00:43:58 +0000
Message-ID: <26799.rc123865911@nixpkgs.nixlore.dev>
In-Reply-To: <26799.r46114733@nixpkgs.nixlore.dev>
References: <26799@nixpkgs.nixlore.dev> <26799.r46114733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26799#discussion_r123865911
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.2.1.nix b/pkgs/development/compilers/ghc/8.2.1.nix
> @@ -1,29 +1,58 @@
> -{ stdenv, lib, fetchurl, bootPkgs, perl, ncurses, libiconv, binutils, coreutils
> +{ stdenv, fetchurl, bootPkgs, perl, binutils, coreutils
>  , autoconf, automake, happy, alex, python3, sphinx, hscolour
> -, buildPlatform, targetPlatform , selfPkgs, cross ? null
> -
> -  # If enabled GHC will be build with the GPL-free but slower integer-simple
> +, ncurses, gmp, libffi
> +, __targetPackages

Can you document this and other non-package non-obvious arguments?
