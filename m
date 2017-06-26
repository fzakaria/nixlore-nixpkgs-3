From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] haskell infra: Fix cross compilation to work with new system
Date: Mon, 26 Jun 2017 16:08:02 +0000
Message-ID: <26799.rc124051618@nixpkgs.nixlore.dev>
In-Reply-To: <26799.rc123865911@nixpkgs.nixlore.dev>
References: <26799@nixpkgs.nixlore.dev> <26799.rc123865911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26799#discussion_r124051618
X-GitHub-Login: Ericson2314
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

This is technically something bound in all-packages, rather than a ghc-specific "configuration argument", but sure. Do note that in https://github.com/NixOS/nixpkgs/pull/26805 I add `__targetInputs` and `__propagatedTargetInputs` so there is no need for this parameter.
