From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boomerang: switch to new active fork, cleanup, maintain
Date: Fri, 19 Jan 2018 20:08:39 +0000
Message-ID: <34021.rc162720641@nixpkgs.nixlore.dev>
In-Reply-To: <34021.patch.242ec8cba243@nixpkgs.nixlore.dev>
References: <34021@nixpkgs.nixlore.dev> <34021.patch.242ec8cba243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34021#discussion_r162720641
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/boomerang/default.nix b/pkgs/development/tools/boomerang/default.nix
> @@ -1,38 +1,43 @@
> -{ stdenv, fetchgit, cmake, expat, qt5, boost }:
> +{ stdenv, fetchFromGitHub, cmake, qtbase }:
>  
>  stdenv.mkDerivation rec {
>    name = "boomerang-${version}";
> -  version = "0.3.99-alpha-2016-11-02";
> +  version = "0.4.0-alpha-20180118";

Could you keep hyphens in the date? (https://nixos.org/nixpkgs/manual/#sec-package-naming documents that `YYYY-MM-DD` is the preferred format)

Why are you changing `0.3.99` to `0.4.0`? The latest tag is `v0.3.99-alpha`, so leaving it as is seems appropriate.
