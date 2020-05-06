From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Enhanced support for Gerbil, Gambit
Date: Wed, 06 May 2020 13:14:26 +0000
Message-ID: <86843.rc420779684@nixpkgs.nixlore.dev>
In-Reply-To: <86843@nixpkgs.nixlore.dev>
References: <86843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86843#discussion_r420779684
X-GitHub-Login: 7c6f434c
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

Should the two `gerbilPackage` definitions be unified and just called with different arguments if needed?
