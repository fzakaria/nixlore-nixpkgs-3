From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] SWT reproducibility
Date: Thu, 30 Sep 2021 08:31:33 +0000
Message-ID: <59999.r767538765@nixpkgs.nixlore.dev>
In-Reply-To: <59999@nixpkgs.nixlore.dev>
References: <59999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59999#pullrequestreview-767538765
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed some dependencies can be cleaned and added:

```diff
diff --git i/pkgs/development/libraries/java/swt/default.nix w/pkgs/development/libraries/java/swt/default.nix
index 348af9d255d..f965a1dc3c5 100644
--- i/pkgs/development/libraries/java/swt/default.nix
+++ w/pkgs/development/libraries/java/swt/default.nix
@@ -1,6 +1,15 @@
-{ lib, stdenv, fetchzip, pkgsBuildHost
-, atk, glib, gtk2, jdk, libGL, libGLU, libXi, libXt, libXtst, libsoup
-, webkitgtk, xorg
+{ lib
+, stdenv
+, fetchzip
+, pkgsBuildHost
+, atk
+, glib
+, gtk2
+, jdk
+, libGL
+, libGLU
+, libXtst
+, gnome2
 }:
 
 let
@@ -56,11 +65,10 @@ in stdenv.mkDerivation rec {
     jdk
     libGL
     libGLU
-    libXi
-    libXt
     libXtst
-    libsoup
-    webkitgtk
+    gnome2.gnome_vfs
+    gnome2.libgnomeui
+    gnome2.libgnome
   ];
 
   patches = [ ./awt-libs.patch ./gtk-libs.patch ];
```
