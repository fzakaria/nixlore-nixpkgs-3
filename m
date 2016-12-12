From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mendeley: 1.16.3 -> 1.17.7 - WIP
Date: Mon, 12 Dec 2016 19:55:42 +0000
Message-ID: <21093.rc92026629@nixpkgs.nixlore.dev>
In-Reply-To: <21093.patch.c23d7dda4732@nixpkgs.nixlore.dev>
References: <21093@nixpkgs.nixlore.dev> <21093.patch.c23d7dda4732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21093#discussion_r92026629
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/mendeley/default.nix b/pkgs/applications/office/mendeley/default.nix
> @@ -1,6 +1,7 @@
>  { fetchurl, stdenv, dpkg, makeWrapper, which
> -,gcc, liborc, xorg, qt4, zlib
> -, ...}:
> +, alsaLib, dbus, expat, fontconfig, freetype, gcc, glib, libcap
> +, liborc, libxml2, libxslt, nss, nspr, sqlite, xorg, qt55, zlib

You should use `qt55.callPackage` in `all-packages.nix` instead of importing `qt55` into the expression. This ensures that everything which depends on Qt 5 is built with the same version.
