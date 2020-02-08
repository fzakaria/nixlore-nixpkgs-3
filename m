From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goldendict: enable on darwin
Date: Sat, 08 Feb 2020 22:21:53 +0000
Message-ID: <79550.rc376738274@nixpkgs.nixlore.dev>
In-Reply-To: <79550.patch.217b221eab2d@nixpkgs.nixlore.dev>
References: <79550@nixpkgs.nixlore.dev> <79550.patch.217b221eab2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79550#discussion_r376738274
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/goldendict/default.nix b/pkgs/applications/misc/goldendict/default.nix
> @@ -1,33 +1,68 @@
> -{ mkDerivation, lib, fetchFromGitHub, pkgconfig, libXtst, libvorbis, hunspell
> -, libao, ffmpeg, libeb, lzo, xz, libtiff, opencc
> -, qtbase, qtsvg, qtwebkit, qtx11extras, qttools, qmake }:
> -mkDerivation {
> +{ stdenv, mkDerivation, fetchFromGitHub, pkgconfig
> +, libXtst, libvorbis, hunspell, lzo, xz, bzip2, libiconv
> +, qtbase, qtsvg, qtwebkit, qtx11extras, qttools, qmake
> +, withCC ? stdenv.isLinux, opencc

Depends on #79570.
