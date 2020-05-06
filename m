From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Enhanced support for Gerbil, Gambit
Date: Wed, 06 May 2020 15:58:13 +0000
Message-ID: <86843.rc420905259@nixpkgs.nixlore.dev>
In-Reply-To: <86843.patch.f9360e7974e6@nixpkgs.nixlore.dev>
References: <86843@nixpkgs.nixlore.dev> <86843.patch.f9360e7974e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86843#discussion_r420905259
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gerbil/gerbil-support.nix b/pkgs/development/compilers/gerbil/gerbil-support.nix
> @@ -0,0 +1,63 @@
> +{ pkgs, gccStdenv, callPackage, fetchFromGitHub }:
> +
> +let stdenv = gccStdenv; in # See ../gambit/build.nix

Any reason not to use `gccStdenv` directly throughout this file?
