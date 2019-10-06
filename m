From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surf: add run-time dependencies to PATH
Date: Sun, 06 Oct 2019 06:20:37 +0000
Message-ID: <70502.rc331772860@nixpkgs.nixlore.dev>
In-Reply-To: <70502.patch.8a0c8b308572@nixpkgs.nixlore.dev>
References: <70502@nixpkgs.nixlore.dev> <70502.patch.8a0c8b308572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70502#discussion_r331772860
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/surf/default.nix b/pkgs/applications/networking/browsers/surf/default.nix
> @@ -1,6 +1,7 @@
> -{ stdenv, fetchurl
> -, pkgconfig, wrapGAppsHook
> +{ lib, stdenv, fetchurl
> +, pkgconfig, wrapGAppsHook, makeWrapper
>  , glib, glib-networking, gsettings-desktop-schemas, gtk, libsoup, webkitgtk
> +, xlibs, dmenu, findutils, gnused, coreutils

Looks like `xlibs` is an alias for `xorg`. Ofborg/hydra doesn't use aliases to discourage their usage IIRC.
