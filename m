From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Remove stdenv.isCross
Date: Thu, 02 Aug 2018 21:51:26 +0000
Message-ID: <44367.rc207386217@nixpkgs.nixlore.dev>
In-Reply-To: <44367.rc207289231@nixpkgs.nixlore.dev>
References: <44367@nixpkgs.nixlore.dev> <44367.rc207289231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44367#discussion_r207386217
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

> Having them support CC_FOR_BUILD would be useful indeed.

Glad you agree. Made https://github.com/mesonbuild/meson/issues/3969 for `CC`/`CC_FOR_BUILD`.

> You can create the cross file in the setup hook at build-time.

Yeah agree making on the fly (probably via setup-hook) is a more reliable way to get this done. Of if we deem Meson important enough, we can make it part of `-wrapper`. (If I do the big refactors I want, probably at the end up the month, those should be a lot simpler freeing up some complexity budget.)

> Any concrete example?

grep for `is_cross` I recall. I had some local changes I could dredge up too. https://github.com/mesonbuild/meson/pull/3689 would have been the first step in ensuring that all of build, host, and target, are treated symmetrically. The next step would be to make cross files and environment detection present their conclusions through the same interface so downstream stuff can read the info in a cross-agnostic manner. Right now, tons of those `is_cross` conditions are deciding whether to query the (detected) native platform or cross file (for host and target, when cross compiling). The alternative would mean just querying build, host, and target information not caring about `is_cross` or provenance (explicitly specified vs inferred).
