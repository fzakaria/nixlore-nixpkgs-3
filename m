From: "Hans-Harro Horn" <h.h.horn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] seafile-client: fix seafile dependency
Date: Wed, 01 Jun 2016 15:06:55 +0000
Message-ID: <15900.patch.da6751a9c5c8@nixpkgs.nixlore.dev>
In-Reply-To: <15900@nixpkgs.nixlore.dev>
References: <15900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15900/commits/da6751a9c5c8d69469a2ff665054f6b847b7ee79
X-GitHub-Login: h2horn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- use new seafile package
- delete obsolete seafile-shared
---
 .../networking/seafile-client/default.nix     |  6 +--
 pkgs/misc/seafile-shared/default.nix          | 41 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 3 insertions(+), 46 deletions(-)
 delete mode 100644 pkgs/misc/seafile-shared/default.nix

diff --git a/pkgs/applications/networking/seafile-client/default.nix b/pkgs/applications/networking/seafile-client/default.nix
index 555667c035ca..7e96be11316a 100644
--- a/pkgs/applications/networking/seafile-client/default.nix
+++ b/pkgs/applications/networking/seafile-client/default.nix
@@ -1,4 +1,4 @@
-{stdenv, fetchurl, writeScript, pkgconfig, cmake, qt4, seafile-shared, ccnet, makeWrapper}:
+{stdenv, fetchurl, writeScript, pkgconfig, cmake, qt4, seafile, ccnet, makeWrapper}:
 
 stdenv.mkDerivation rec
 {
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec
     sha256 = "ae6975bc1adf45d09cf9f6332ceac7cf285f8191f6cf50c6291ed45f8cf4ffa5";
   };
 
-  buildInputs = [ pkgconfig cmake qt4 seafile-shared makeWrapper ];
+  buildInputs = [ pkgconfig cmake qt4 seafile makeWrapper ];
 
   builder = writeScript "${name}-builder.sh" ''
     source $stdenv/setup
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec
     make install
 
     wrapProgram $out/bin/seafile-applet \
-      --suffix PATH : ${ccnet}/bin:${seafile-shared}/bin
+      --suffix PATH : ${ccnet}/bin:${seafile}/bin
     '';
 
   meta =
diff --git a/pkgs/misc/seafile-shared/default.nix b/pkgs/misc/seafile-shared/default.nix
deleted file mode 100644
index 16464ab27e3e..000000000000
--- a/pkgs/misc/seafile-shared/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{stdenv, fetchurl, which, automake, autoconf, pkgconfig, curl, libtool, vala, python, intltool, fuse, ccnet}:
-
-stdenv.mkDerivation rec
-{
-  version = "5.0.7";
-  name = "seafile-shared-${version}";
-
-  src = fetchurl
-  {
-    url = "https://github.com/haiwen/seafile/archive/v${version}.tar.gz";
-    sha256 = "ec166c86a41e7ab3b1ae97a56326ab4a2b1ec38686486b956c3d153b8023c670";
-  };
-
-  buildInputs = [ which automake autoconf pkgconfig libtool vala python intltool fuse ];
-  propagatedBuildInputs = [ ccnet curl ];
-
-  preConfigure = ''
-  sed -ie 's|/bin/bash|/bin/sh|g' ./autogen.sh
-  ./autogen.sh
-  '';
-
-  configureFlags = "--disable-server --disable-console";
-
-  buildPhase = "make -j1";
-
-  postInstall = ''
-  # Remove seafile binary
-  rm -rf "$out/bin/seafile"
-  # Remove cli client binary
-  rm -rf "$out/bin/seaf-cli"
-  '';
-
-  meta =
-  {
-    homepage = "https://github.com/haiwen/seafile";
-    description = "Shared components of Seafile: seafile-daemon, libseafile, libseafile python bindings, manuals, and icons";
-    license = stdenv.lib.licenses.gpl3;
-    platforms = stdenv.lib.platforms.linux;
-    maintainers = [ stdenv.lib.maintainers.calrama ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 54f467e0945d..6af2b84375b5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16692,8 +16692,6 @@ in
 
   sct = callPackage ../tools/X11/sct {};
 
-  seafile-shared = callPackage ../misc/seafile-shared { };
-
   slock = callPackage ../misc/screensavers/slock { };
 
   snapraid = callPackage ../tools/filesystems/snapraid { };
