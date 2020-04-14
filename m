From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multimc: 0.6.7 -> 0.6.11
Date: Tue, 14 Apr 2020 12:59:27 +0000
Message-ID: <83742.rc408115841@nixpkgs.nixlore.dev>
In-Reply-To: <83742.patch.d44b9d302802@nixpkgs.nixlore.dev>
References: <83742@nixpkgs.nixlore.dev> <83742.patch.d44b9d302802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83742#discussion_r408115841
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/multimc/default.nix b/pkgs/games/multimc/default.nix
> @@ -1,10 +1,10 @@
> -{ stdenv, mkDerivation, fetchFromGitHub, cmake, jdk, zlib, file, makeWrapper, xorg, libpulseaudio, qtbase }:
> +{ stdenv, fetchFromGitHub, cmake, jdk, zlib, file, makeWrapper, xorg, libpulseaudio, qtbase }:
>  
>  let
>    libpath = with xorg; stdenv.lib.makeLibraryPath [ libX11 libXext libXcursor libXrandr libXxf86vm libpulseaudio ];
> -in mkDerivation rec {
> +in stdenv.mkDerivation rec {

please revert this change here that changes what deriver is used.
This package uses `libsForQt5.callPackage` which brings the `qt5` specific `mkDerivation` and libraries into scope. So in fact, `stdenv.mkDerivation` != `mkDerivation` in this case.
