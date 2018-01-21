From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boomerang: switch to new active fork, cleanup, maintain
Date: Sun, 21 Jan 2018 21:37:50 +0000
Message-ID: <34021.rc162826461@nixpkgs.nixlore.dev>
In-Reply-To: <34021.rc162720641@nixpkgs.nixlore.dev>
References: <34021@nixpkgs.nixlore.dev> <34021.rc162720641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34021#discussion_r162826461
X-GitHub-Login: dtzWill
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

It's the version the code gives itself currently: https://github.com/ceeac/boomerang/blob/dc53653f2374676c07296b4c51eed4ac4eeba127/cmake-scripts/boomerang-version.cmake#L11

Happy to conform with date, wasn't sure how to handle this.
My understanding is that `2018-01-18` (nothing else) is preferred, but didn't want to "break" upgrades by anyone currently having it installed.  Will change as you suggest.
