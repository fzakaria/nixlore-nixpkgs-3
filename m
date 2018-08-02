From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Remove stdenv.isCross
Date: Thu, 02 Aug 2018 20:34:15 +0000
Message-ID: <44367.rc207364361@nixpkgs.nixlore.dev>
In-Reply-To: <44367.rc207289231@nixpkgs.nixlore.dev>
References: <44367@nixpkgs.nixlore.dev> <44367.rc207289231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44367#discussion_r207364361
X-GitHub-Login: Ericson2314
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

It's not *that* bad. I fixed some terminology in https://github.com/mesonbuild/meson/blob/master/docs/markdown/Cross-compilation.md without issue (i.e. the thing itself did the mostly right thing) for example.

The concrete issue is that pops up here is Meson handles compiler env vars incorrectly.

With autoconf, `CC_FOR_BUILD` (or long ago + still in Linux `HOST_CC`) targets the build platform, `CC` targets the host platform, and `CC_FOR_TARGET` targets the target platform. The `_FOR_*` ones are defaulted in the native case so the build system writer doesn't need any special casing. With Meson, `CC` always targets the native platform, so sometimes it's for build and host, and sometimes it's  for build.

What's going in Nix is a) we need to wip out our autoconf-style `CC` (and other variables, which isn't done yet) and b) we are making a cross file baked into meson, which is also sketchy cause we don't know what compilers we'll have in actuality. Since meson is making the file, and already a `nativeBuildInput` it's only a little stretch to pretend it's a cross compile and use `targetPlatform` according too for the build hook bug yuck.

This reflects a larger issue that meson's *implementation* constantly thinks "native vs foreign" rather than "build vs host vs target" which leads to tons of needless and hazardous conditional code.

I opened https://github.com/mesonbuild/meson/issues/3282 before I knew it used `CC` incorrectly in the cross case. I suppose I should open another making it use the env vars like autoconf.
