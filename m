From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Remove stdenv.isCross
Date: Thu, 02 Aug 2018 19:28:59 +0000
Message-ID: <44367.rc207346060@nixpkgs.nixlore.dev>
In-Reply-To: <44367.rc207289231@nixpkgs.nixlore.dev>
References: <44367@nixpkgs.nixlore.dev> <44367.rc207289231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44367#discussion_r207346060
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

I mean a bug in the Nix expression. This can't be right?

````
 60     [host_machine]
 61     system = '${targetPlatform.parsed.kernel.name}'
 62     cpu_family = '${targetPlatform.parsed.cpu.family}'
 63     cpu = '${targetPlatform.parsed.cpu.name}'
 64     endian = ${if targetPlatform.isLittleEndian then "'little'" else "'big'"}
````
The only place where you care about `targetPlatform` is when building a cross compiler. I don't see why meson would ever apply here.
