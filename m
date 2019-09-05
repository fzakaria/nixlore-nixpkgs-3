From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minecraft: 2015-07-24 -> 2.1.5965 (closes #68123)
Date: Thu, 05 Sep 2019 22:56:48 +0000
Message-ID: <68175.rc321517914@nixpkgs.nixlore.dev>
In-Reply-To: <68175.patch.3a635da857bb@nixpkgs.nixlore.dev>
References: <68175@nixpkgs.nixlore.dev> <68175.patch.3a635da857bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68175#discussion_r321517914
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/minecraft/default.nix b/pkgs/games/minecraft/default.nix
> @@ -1,50 +1,95 @@
> -{ stdenv, fetchurl, makeDesktopItem, makeWrapper
> -, jdk, jre, libpulseaudio, libXxf86vm
> +{ stdenv, fetchurl, dpkg, makeWrapper, jre, xlibs, zlib, nss, nspr, fontconfig, gnome2, cairo, expat, alsaLib, cups, dbus, atk, gtk2-x11, gdk_pixbuf, glib, curl, flite, freetype, libpulseaudio, systemd, libXxf86vm

Please list these one per line
```
{ stdenv,
, fetchurl
, dpkg
...
```
Pretty much the style we've converged on.
