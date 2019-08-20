From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postman: 7.0.7 -> 7.6.0
Date: Tue, 20 Aug 2019 21:26:30 +0000
Message-ID: <67115.rc315911205@nixpkgs.nixlore.dev>
In-Reply-To: <67115.patch.e4c243d6a0cc@nixpkgs.nixlore.dev>
References: <67115@nixpkgs.nixlore.dev> <67115.patch.e4c243d6a0cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67115#discussion_r315911205
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/postman/default.nix b/pkgs/development/web/postman/default.nix
> @@ -1,18 +1,53 @@
> [...]
> +{ stdenv, lib, fetchurl, pkgs, makeWrapper, makeDesktopItem, wrapGAppsHook
> +, atk, at-spi2-atk, alsaLib, cairo, cups, dbus, expat, gdk-pixbuf, glib, gtk3
> +, freetype, fontconfig, nss, nspr, pango, udev, libX11, libxcb, libXi
> +, libXcursor, libXdamage, libXrandr, libXcomposite, libXext, libXfixes
> +, libXrender, libXtst, libXScrnSaver
> +}:
> +
> +with stdenv.lib;

file wide "with's" should be discouraged. Since you're also receiving lib, you can just use "lib"
```suggestion
with stdenv.lib;
```
