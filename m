From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Enhanced support for Gerbil, Gambit
Date: Wed, 06 May 2020 13:38:07 +0000
Message-ID: <86843.rc420796689@nixpkgs.nixlore.dev>
In-Reply-To: <86843.rc420779684@nixpkgs.nixlore.dev>
References: <86843@nixpkgs.nixlore.dev> <86843.rc420779684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86843#discussion_r420796689
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gerbil/gerbil-tools.nix b/pkgs/development/compilers/gerbil/gerbil-tools.nix
> @@ -0,0 +1,53 @@
> +{ pkgs, gccStdenv, callPackage, fetchFromGitHub, gambit, gambit-unstable }:
> +
> +let stdenv = gccStdenv; in # See ../gambit/build.nix
> +
> +rec {
> +  gerbilPackage = {

Oops, I forgot to delete `gerbil-tools` after renaming it to `gerbil-support` (because there's a `gerbil-tools` package in the gerbil-directory).
