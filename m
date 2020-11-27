From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot: add mono support
Date: Fri, 27 Nov 2020 01:06:39 +0000
Message-ID: <88006.rc531287480@nixpkgs.nixlore.dev>
In-Reply-To: <88006.patch.a6b1d209b22f@nixpkgs.nixlore.dev>
References: <88006@nixpkgs.nixlore.dev> <88006.patch.a6b1d209b22f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88006#discussion_r531287480
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/default.nix b/pkgs/development/tools/godot/default.nix
> @@ -1,12 +1,17 @@
>  { stdenv, lib, fetchFromGitHub, scons, pkgconfig, libX11, libXcursor
>  , libXinerama, libXrandr, libXrender, libpulseaudio ? null
>  , libXi ? null, libXext, libXfixes, freetype, openssl
> -, alsaLib, libGLU, zlib, yasm ? null }:
> +, alsaLib, libGLU, zlib, yasm ? null, withMono ? false, mono
> +, msbuild, godot, fetchurl, makeWrapper, dotnetPackages }:

```suggestion
, alsaLib, libGLU, zlib, yasm ? null
, withMono ? false, mono, msbuild, godot, fetchurl, makeWrapper, dotnetPackages }:
```
