From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitkraken: 6.0.0 -> 6.0.1
Date: Mon, 05 Aug 2019 17:34:51 +0000
Message-ID: <65924.c518327501@nixpkgs.nixlore.dev>
In-Reply-To: <65924@nixpkgs.nixlore.dev>
References: <65924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65924#issuecomment-518327501
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To start, it looks like certain binaries need `openssl_1_1` and `e2fsprogs`.
> From there I think something is up with the native modules.

Ah-ha!
Thanks for that, I did not realize I would need to check the node modules as well.
In this case, adding `e2fsprogs` and `krb5` seemed to do the trick.

Edit: diff for clarity:
``` diff
--- a/pkgs/applications/version-management/gitkraken/default.nix
+++ b/pkgs/applications/version-management/gitkraken/default.nix
@@ -3,6 +3,7 @@
 , libX11, libXi, libxcb, libXext, libXcursor, glib, libXScrnSaver, libxkbfile, libXtst
 , nss, nspr, cups, fetchurl, expat, gdk_pixbuf, libXdamage, libXrandr, dbus
 , dpkg, makeDesktopItem, openssl, wrapGAppsHook, hicolor-icon-theme, at-spi2-atk, libuuid
+, e2fsprogs, krb5
 }:
 
 with stdenv.lib;
@@ -55,6 +56,8 @@ stdenv.mkDerivation rec {
     openssl
     at-spi2-atk
     libuuid
+    e2fsprogs
+    krb5
   ];
 
   desktopItem = makeDesktopItem {
```
