From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Remove stdenv.isCross
Date: Thu, 02 Aug 2018 21:42:36 +0000
Message-ID: <44367.rc207384225@nixpkgs.nixlore.dev>
In-Reply-To: <44367.rc207289231@nixpkgs.nixlore.dev>
References: <44367@nixpkgs.nixlore.dev> <44367.rc207289231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44367#discussion_r207384225
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/meson/default.nix b/pkgs/development/tools/build-managers/meson/default.nix
> @@ -1,7 +1,6 @@
> -{ lib, python3Packages, stdenv, targetPlatform, writeTextDir, substituteAll }: let
> -  targetPrefix = lib.optionalString stdenv.isCross
> -                   (targetPlatform.config + "-");
> -in python3Packages.buildPythonApplication rec {
> +{ lib, python3Packages, stdenv, targetPlatform, writeTextDir, substituteAll }:

> With Meson, CC always targets the native platform, so sometimes it's for build and host, and sometimes it's for build.

Right, if setting CC overrides the native compiler even when a cross file is present, that will be painful. Having them support `CC_FOR_BUILD` would be useful indeed.

> we are making a cross file baked into meson, which is also sketchy cause we don't know what compilers we'll have in actuality.

You can create the cross file in the setup hook at build-time. I presume it would be needed anyway if you ever need to tell meson about say, a cross Fortran compiler and not have meson depend on gfortran all the time.

> This reflects a larger issue that meson's implementation constantly thinks "native vs foreign" rather than "build vs host vs target" which leads to tons of needless and hazardous conditional code.

Any concrete example?
