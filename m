From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Remove stdenv.isCross
Date: Thu, 02 Aug 2018 18:55:20 +0000
Message-ID: <44367.rc207337127@nixpkgs.nixlore.dev>
In-Reply-To: <44367.rc207289231@nixpkgs.nixlore.dev>
References: <44367@nixpkgs.nixlore.dev> <44367.rc207289231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44367#discussion_r207337127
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

Yes indeed. Meson is a bit confused with cross :(. I was hoping to fix it, starting with https://github.com/mesonbuild/meson/pull/3689 which I thought would be uncontroversial. But it was, and then I think I burnt some credibility in the process.
