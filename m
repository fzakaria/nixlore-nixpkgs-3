From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update and improve Mono
Date: Wed, 01 Mar 2017 10:55:34 +0000
Message-ID: <23295.rc103657796@nixpkgs.nixlore.dev>
In-Reply-To: <23295.rc103607881@nixpkgs.nixlore.dev>
References: <23295@nixpkgs.nixlore.dev> <23295.rc103607881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23295#discussion_r103657796
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/mono/default.nix b/pkgs/development/compilers/mono/default.nix
> @@ -0,0 +1,120 @@
> +{ stdenv, lib, fetchurl, fetchpatch, callPackage, cmake, bison, pkgconfig, perl, python2
> +, gettext, ncurses, zlib, cacert
> +, Foundation, libobjc
> +, withX11 ? true, libgdiplus, libX11, libXinerama, cairo, glib, gtk2, gdk_pixbuf, librsvg
> +, withCUPS ? true, cups
> +, withALSA ? true, alsaLib
> +, withLLVM ? true
> +}:

I see, thank you for double-checking. Fixed, also made it so that GTK and friends aren't used on Darwin -- does that sound right?
