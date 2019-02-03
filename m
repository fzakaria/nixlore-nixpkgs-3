From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] all-packages.nix: move defaults to package files
Date: Sun, 03 Feb 2019 17:02:35 +0000
Message-ID: <55129.rc253310211@nixpkgs.nixlore.dev>
In-Reply-To: <55129.rc253308226@nixpkgs.nixlore.dev>
References: <55129@nixpkgs.nixlore.dev> <55129.rc253308226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55129#discussion_r253310211
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/ghostscript/default.nix b/pkgs/misc/ghostscript/default.nix
> @@ -1,12 +1,13 @@
> -{ stdenv, lib, fetchurl, pkgconfig, zlib, expat, openssl, autoconf
> +{ config, stdenv, lib, fetchurl, pkgconfig, zlib, expat, openssl, autoconf
>  , libjpeg, libpng, libtiff, freetype, fontconfig, libpaper, jbig2dec
>  , libiconv, ijs
> -, x11Support ? false, xlibsWrapper ? null
> -, cupsSupport ? false, cups ? null
> +, cupsSupport ? config.ghostscript.cups or (!stdenv.isDarwin), cups ? null
> +, x11Support ? cupsSupport, xlibsWrapper ? null # with CUPS, X11 only adds very little

Ah, I see. Well, a) it is just another variable binding, so not that much of a difference, IMHO b) I don't see any other options in this case as applying `config.ghostscript or {}` in `all-packages.nix` will do the wrong thing.
