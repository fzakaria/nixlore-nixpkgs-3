From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] processing: 3.5.3 -> 3.5.4 | fix / refactor
Date: Mon, 18 May 2020 13:07:36 +0000
Message-ID: <88034.rc426611934@nixpkgs.nixlore.dev>
In-Reply-To: <88034.patch.0e3a063232fc@nixpkgs.nixlore.dev>
References: <88034@nixpkgs.nixlore.dev> <88034.patch.0e3a063232fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88034#discussion_r426611934
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/processing/default.nix b/pkgs/applications/graphics/processing/default.nix
> @@ -1,58 +1,133 @@
> -{ stdenv, fetchFromGitHub, fetchurl, xmlstarlet, makeWrapper, ant, jdk, rsync, javaPackages, libXxf86vm, gsettings-desktop-schemas }:
> -
> -stdenv.mkDerivation rec {
> +{ stdenv, lib, jdk, patchelf, makeWrapper, xlibs, zip, unzip, rsync

[1/2]
```suggestion
{ stdenv, lib, jdk, patchelf, makeWrapper, xlibs, zip, unzip, rsync, fetchzip
```
[`fetchTarball`](https://nixos.org/nix/manual/#ssec-builtins) is meant to pull Nix expressions at evaluation time. If Nixpkgs `fetchzip` (despite its name) is used instead it should help with the OfBorg error.
