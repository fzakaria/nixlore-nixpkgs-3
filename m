From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] mikutter: move gem overrides to global gem-config
Date: Wed, 17 May 2017 10:11:41 +0000
Message-ID: <25852.patch.549110006d82@nixpkgs.nixlore.dev>
In-Reply-To: <25852@nixpkgs.nixlore.dev>
References: <25852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25852/commits/549110006d829942e29a58f105fee0eac2732c2f
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/mikutter/default.nix   | 46 ++++++++-----------
 .../ruby-modules/gem-config/default.nix       | 26 ++++++++++-
 pkgs/top-level/all-packages.nix               |  5 +-
 3 files changed, 45 insertions(+), 32 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/mikutter/default.nix b/pkgs/applications/networking/instant-messengers/mikutter/default.nix
index 3b55c34725cd..df236fe86076 100644
--- a/pkgs/applications/networking/instant-messengers/mikutter/default.nix
+++ b/pkgs/applications/networking/instant-messengers/mikutter/default.nix
@@ -1,5 +1,7 @@
-{ stdenv, fetchurl, makeWrapper, bundlerEnv, ruby , alsaUtils, gtk, libnotify
-, libXdmcp, pcre, pkgconfig, pthread_stubs, which, zlib }:
+{ stdenv, fetchurl, makeWrapper
+, bundlerEnv, ruby, pkgconfig
+, alsaUtils, libnotify, which, wrapGAppsHook, gtk2
+}:
 
 stdenv.mkDerivation rec {
   name = "mikutter-${version}";
@@ -14,29 +16,11 @@ stdenv.mkDerivation rec {
     name = "mikutter-${version}-gems";
     gemdir = ./.;
 
-    gemConfig = {
-      atk = attrs: { buildInputs = [ gtk pcre pkgconfig ]; };
-      cairo = attrs: {
-        buildInputs = [ gtk libXdmcp pcre pkgconfig pthread_stubs ];
-      };
-      gio2 = attrs: { buildInputs = [ gtk pcre pkgconfig ]; };
-      glib2 = attrs: { buildInputs = [ gtk pcre pkgconfig ]; };
-      gtk2 = attrs: {
-        buildInputs = [ gtk pcre libXdmcp pkgconfig pthread_stubs ];
-        # CFLAGS must be set for this gem to detect gdkkeysyms.h correctly
-        CFLAGS = "-I${gtk.dev}/include/gtk-2.0 -I/non-existent-path";
-      };
-      gobject-introspection = attrs: { buildInputs = [ gtk pcre pkgconfig ]; };
-      pango = attrs: {
-        buildInputs = [ gtk libXdmcp pcre pkgconfig pthread_stubs ];
-      };
-      nokogiri = attrs: { buildInputs = [ zlib ]; };
-    };
-
     inherit ruby;
   };
 
-  buildInputs = [ makeWrapper alsaUtils gtk libnotify ruby which ];
+  buildInputs = [ alsaUtils libnotify which gtk2 ruby ];
+  nativeBuildInputs = [ wrapGAppsHook ];
 
   postUnpack = ''
     rm -rf $sourceRoot/vendor
@@ -48,17 +32,27 @@ stdenv.mkDerivation rec {
     rm -v README LICENSE
 
     cp -rv . $out
-    makeWrapper $out/mikutter.rb $out/bin/mikutter \
-      --prefix PATH : "${ruby}/bin:${alsaUtils}/bin:${libnotify}/bin" \
-      --prefix GEM_HOME : "${env}/${env.ruby.gemPath}" \
-      --prefix GI_TYPELIB_PATH : "$GI_TYPELIB_PATH" \
+    mkdir $out/bin/
+    # hack wrapGAppsHook wants a file not a symlink
+    mv $out/mikutter.rb $out/bin/mikutter
+
+    gappsWrapperArgs+=(
+      --prefix PATH : "${ruby}/bin:${alsaUtils}/bin:${libnotify}/bin"
+      --prefix GEM_HOME : "${env}/${env.ruby.gemPath}"
       --set DISABLE_BUNDLER_SETUP 1
+    )
 
     mkdir -p $out/share/mikutter $out/share/applications
     ln -sv $out/core/skin $out/share/mikutter/skin
     substituteAll ${./mikutter.desktop} $out/share/applications/mikutter.desktop
   '';
 
+  postFixup = ''
+    mv $out/bin/.mikutter-wrapped $out/mikutter.rb
+    substituteInPlace $out/bin/mikutter \
+      --replace "$out/bin/.mikutter-wrapped" "$out/mikutter.rb"
+  '';
+
   meta = with stdenv.lib; {
     description = "An extensible Twitter client";
     homepage = "https://mikutter.hachune.net";
diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index d5595c04e3a2..5fdf1c3a6917 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -20,8 +20,8 @@
 { lib, fetchurl, writeScript, ruby, kerberos, libxml2, libxslt, python, stdenv, which
 , libiconv, postgresql, v8_3_16_14, clang, sqlite, zlib, imagemagick
 , pkgconfig , ncurses, xapian_1_2_22, gpgme, utillinux, fetchpatch, tzdata, icu, libffi
-, cmake, libssh2, openssl, mysql, darwin, git, perl, gecode_3, curl
-, libmsgpack, qt48, libsodium, snappy, libossp_uuid, lxc, libpcap
+, cmake, libssh2, openssl, mysql, darwin, git, perl, pcre, gecode_3, curl
+, libmsgpack, qt48, libsodium, snappy, libossp_uuid, lxc, libpcap, xlibs, gtk2
 }@args:
 
 let
@@ -29,6 +29,8 @@ let
 in
 
 {
+  atk = attrs: { buildInputs = [ gtk2 pcre pkgconfig ]; };
+
   bundler = attrs:
     let
       templates = "${attrs.ruby.gemPath}/gems/${attrs.gemName}-${attrs.version}/lib/bundler/templates/";
@@ -44,6 +46,10 @@ in
       '';
     };
 
+  cairo = attrs: {
+    buildInputs = [ gtk2 pcre pkgconfig xlibs.libpthreadstubs xlibs.libXdmcp];
+  };
+
   capybara-webkit = attrs: {
     buildInputs = [ qt48 ];
   };
@@ -72,6 +78,18 @@ in
     buildInputs = [ gpgme ];
   };
 
+  gio2 = attrs: { buildInputs = [ gtk2 pcre pkgconfig ]; };
+
+  glib2 = attrs: { buildInputs = [ gtk2 pcre pkgconfig ]; };
+
+  gtk2 = attrs: {
+    buildInputs = [ gtk2 pcre pkgconfig xlibs.libpthreadstubs xlibs.libXdmcp];
+    # CFLAGS must be set for this gem to detect gdkkeysyms.h correctly
+    CFLAGS = "-I${gtk2.dev}/include/gtk-2.0 -I/non-existent-path";
+  };
+
+  gobject-introspection = attrs: { buildInputs = [ gtk2 pcre pkgconfig ]; };
+
   hitimes = attrs: {
     buildInputs =
       stdenv.lib.optionals stdenv.isDarwin
@@ -131,6 +149,10 @@ in
     ] ++ lib.optional stdenv.isDarwin "--with-iconv-dir=${libiconv}";
   };
 
+  pango = attrs: {
+    buildInputs = [ gtk2 xlibs.libXdmcp pcre pkgconfig xlibs.libpthreadstubs ];
+  };
+
   patron = attrs: {
     buildInputs = [ curl ];
   };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8520c9695d64..10b3f7a23589 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3005,10 +3005,7 @@ with pkgs;
 
   mgba = libsForQt5.callPackage ../misc/emulators/mgba { };
 
-  mikutter = callPackage ../applications/networking/instant-messengers/mikutter {
-    gtk = gtk2;
-    inherit (xorg) libXdmcp;
-  };
+  mikutter = callPackage ../applications/networking/instant-messengers/mikutter { };
 
   mimeo = callPackage ../tools/misc/mimeo { };
 
