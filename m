From: "gnidorah" <gnidorah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] way-cooler: move generic deps overrides to default-crate-overrides.nix
Date: Mon, 25 Dec 2017 09:41:17 +0000
Message-ID: <33044.patch.411435b3fabf@nixpkgs.nixlore.dev>
In-Reply-To: <33044@nixpkgs.nixlore.dev>
References: <33044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33044/commits/411435b3fabfb13449ddd1230cc317aacd10ea96
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/way-cooler/default.nix    | 24 +++--------------
 .../rust/default-crate-overrides.nix          | 26 ++++++++++++++++++-
 2 files changed, 29 insertions(+), 21 deletions(-)

diff --git a/pkgs/applications/window-managers/way-cooler/default.nix b/pkgs/applications/window-managers/way-cooler/default.nix
index e00f3ee695a3..40ee93c6380b 100644
--- a/pkgs/applications/window-managers/way-cooler/default.nix
+++ b/pkgs/applications/window-managers/way-cooler/default.nix
@@ -1,5 +1,5 @@
-{ stdenv, fetchFromGitHub, fetchurl, pkgconfig, makeWrapper, symlinkJoin, writeShellScriptBin, callPackage, defaultCrateOverrides
-, wayland, wlc, dbus_libs, dbus_glib, cairo, libxkbcommon, pam, python3Packages, lemonbar, gdk_pixbuf, lua5_3
+{ stdenv, fetchurl, makeWrapper, symlinkJoin, writeShellScriptBin, callPackage, defaultCrateOverrides
+, wayland, wlc, cairo, libxkbcommon, pam, python3Packages, lemonbar, gdk_pixbuf, lua5_3
 }:
 
 let
@@ -13,13 +13,6 @@ let
     crateOverrides = defaultCrateOverrides // {
 
     way-cooler = attrs: { buildInputs = [ wlc cairo libxkbcommon fakegit gdk_pixbuf lua5_3 ]; };
-    dbus = attrs: { buildInputs = [ pkgconfig dbus_libs ]; };
-    gobject-sys = attrs: { buildInputs = [ dbus_glib ]; };
-    gio-sys = attrs: { buildInputs = [ dbus_glib ]; };
-    gdk-pixbuf-sys = attrs: { buildInputs = [ dbus_glib ]; };
-    gdk-pixbuf = attrs: { buildInputs = [ dbus_glib gdk_pixbuf ]; };
-    cairo-rs = attrs: { buildInputs = [ cairo ]; };
-    xcb = attrs: { buildInputs = [ python3Packages.python ]; };
   };}).overrideAttrs (oldAttrs: rec {
     nativeBuildInputs = [ makeWrapper ];
 
@@ -32,11 +25,7 @@ let
       mv way_cooler way-cooler
     '';
   });
-  wc-bg = ((callPackage ./wc-bg.nix {}).wc_bg_0_3_0.override {
-    crateOverrides = defaultCrateOverrides // {
-
-    dbus = attrs: { buildInputs = [ pkgconfig dbus_libs ]; };
-  };}).overrideAttrs (oldAttrs: rec {
+  wc-bg = (callPackage ./wc-bg.nix {}).wc_bg_0_3_0.overrideAttrs (oldAttrs: rec {
     nativeBuildInputs = [ makeWrapper ];
 
     postFixup = ''
@@ -44,11 +33,7 @@ let
         --prefix LD_LIBRARY_PATH : "${stdenv.lib.makeLibraryPath [ wayland ]}"
     '';
   });
-  wc-grab = ((callPackage ./wc-grab.nix {}).wc_grab_0_3_0.override {
-    crateOverrides = defaultCrateOverrides // {
-
-    dbus = attrs: { buildInputs = [ pkgconfig dbus_libs ]; };
-  };}).overrideAttrs (oldAttrs: rec {
+  wc-grab = (callPackage ./wc-grab.nix {}).wc_grab_0_3_0.overrideAttrs (oldAttrs: rec {
     postFixup = ''
       cd $out/bin
       mv wc_grab wc-grab
@@ -58,7 +43,6 @@ let
     crateOverrides = defaultCrateOverrides // {
 
     wc-lock = attrs: { buildInputs = [ pam ]; };
-    libdbus-sys = attrs: { buildInputs = [ pkgconfig dbus_libs ]; };
   };}).overrideAttrs (oldAttrs: rec {
     nativeBuildInputs = [ makeWrapper ];
 
diff --git a/pkgs/build-support/rust/default-crate-overrides.nix b/pkgs/build-support/rust/default-crate-overrides.nix
index c074d46a7f75..3667fd8818be 100644
--- a/pkgs/build-support/rust/default-crate-overrides.nix
+++ b/pkgs/build-support/rust/default-crate-overrides.nix
@@ -1,4 +1,4 @@
-{ pkgconfig, sqlite, openssl, ... }:
+{ pkgconfig, sqlite, openssl, dbus_libs, dbus_glib, gdk_pixbuf, cairo, python3, ... }:
 
 {
   libsqlite3-sys = attrs: {
@@ -7,4 +7,28 @@
   openssl-sys = attrs: {
     buildInputs = [ pkgconfig openssl ];
   };
+  dbus = attrs: {
+    buildInputs = [ pkgconfig dbus_libs ];
+  };
+  libdbus-sys = attrs: {
+    buildInputs = [ pkgconfig dbus_libs ];
+  };
+  gobject-sys = attrs: {
+    buildInputs = [ dbus_glib ];
+  };
+  gio-sys = attrs: {
+    buildInputs = [ dbus_glib ];
+  };
+  gdk-pixbuf-sys = attrs: {
+    buildInputs = [ dbus_glib ];
+  };
+  gdk-pixbuf = attrs: {
+    buildInputs = [ gdk_pixbuf ];
+  };
+  cairo-rs = attrs: {
+    buildInputs = [ cairo ];
+  };
+  xcb = attrs: {
+    buildInputs = [ python3 ];
+  };
 }
