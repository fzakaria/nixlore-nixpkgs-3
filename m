From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supertuxkart: 0.9 -> 0.9.2
Date: Sat, 21 Jan 2017 14:26:34 +0000
Message-ID: <22013.rc97199140@nixpkgs.nixlore.dev>
In-Reply-To: <22013.patch.0d785c598616@nixpkgs.nixlore.dev>
References: <22013@nixpkgs.nixlore.dev> <22013.patch.0d785c598616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22013#discussion_r97199140
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/super-tux-kart/default.nix b/pkgs/games/super-tux-kart/default.nix
> @@ -1,45 +1,53 @@
> -{ fetchgit, fetchsvn, cmake, stdenv, plib, SDL, openal, freealut, mesa
> -, libvorbis, libogg, gettext, libXxf86vm, curl, pkgconfig
> -, fribidi, autoconf, automake, libtool, bluez, libjpeg, libpng }:
> +{ stdenv, fetchFromGitHub, fetchsvn, cmake, pkgconfig
> +, openal, freealut, mesa
> +, libvorbis, libogg, gettext, curl, pkgconfig, freetype

You're using pkgconfig twice here. This doesn't evaluate: 

    error: duplicate formal function argument ‘pkgconfig’ at /home/fpletz/src/nixpkgs/pkgs/games/super-tux-kart/default.nix:1:45
