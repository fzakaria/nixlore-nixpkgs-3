From: "juliendehos" <juliendehos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gede: 2.14.1 -> 2.15.1
Date: Fri, 10 Jan 2020 11:09:40 +0000
Message-ID: <77305.rc365184692@nixpkgs.nixlore.dev>
In-Reply-To: <77305.rc365181733@nixpkgs.nixlore.dev>
References: <77305@nixpkgs.nixlore.dev> <77305.rc365181733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77305#discussion_r365184692
X-GitHub-Login: juliendehos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/gede/default.nix b/pkgs/development/tools/misc/gede/default.nix
> @@ -1,12 +1,12 @@
> -{ stdenv, fetchurl, makeWrapper, python, qmake, ctags, gdb }:
> +{ mkDerivation, lib, fetchurl, makeWrapper, python, qmake, ctags, gdb }:
>  
> -stdenv.mkDerivation rec {
> -  pname = "gede";
> -  version = "2.14.1";
> +mkDerivation rec {
> +  name = "gede-${version}";

Yes, thanks.
I fixed `pname` and `url`.
