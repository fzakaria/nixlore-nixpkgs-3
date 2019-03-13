From: "Pedro Pombeiro" <pombeirp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] appimagekit: copy missing mksquashfs and desktop-file-utils
Date: Wed, 13 Mar 2019 16:47:37 +0000
Message-ID: <57591.patch.cad4b8574ef2@nixpkgs.nixlore.dev>
In-Reply-To: <57591@nixpkgs.nixlore.dev>
References: <57591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57591/commits/cad4b8574ef29e16f20cab1f22028d1f62ea1fbf
X-GitHub-Login: pedropombeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package-management/appimagekit/default.nix | 18 +++++++++++++++---
 .../package-management/appimagekit/nix.patch   | 13 -------------
 2 files changed, 15 insertions(+), 16 deletions(-)

diff --git a/pkgs/tools/package-management/appimagekit/default.nix b/pkgs/tools/package-management/appimagekit/default.nix
index a5a98f6e0eca..b4b339edb5f7 100644
--- a/pkgs/tools/package-management/appimagekit/default.nix
+++ b/pkgs/tools/package-management/appimagekit/default.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchFromGitHub
-, pkgconfig, cmake, autoconf, automake, libtool
+, pkgconfig, cmake, autoconf, automake, libtool, makeWrapper
 , wget, xxd, desktop-file-utils, file
-, glib, zlib, cairo, openssl, fuse, xz, squashfuse, inotify-tools, libarchive
+, gnupg, glib, zlib, cairo, openssl, fuse, xz, squashfuse, inotify-tools, libarchive
 , squashfsTools
 , gtest
 }:
@@ -72,9 +72,13 @@ in stdenv.mkDerivation rec {
   buildInputs = [
     glib zlib cairo openssl fuse
     xz inotify-tools libarchive
-    squashfsTools
+    squashfsTools makeWrapper
   ];
 
+  postPatch = ''
+    substituteInPlace src/appimagetool.c --replace "/usr/bin/file" "${file}/bin/file"
+  '';
+
   preConfigure = ''
     export HOME=$(pwd)
   '';
@@ -90,6 +94,14 @@ in stdenv.mkDerivation rec {
     "-DBUILD_TESTING=${if doCheck then "ON" else "OFF"}"
   ];
 
+  postInstall = ''
+    cp "${squashfsTools}/bin/mksquashfs" "$out/lib/appimagekit/"
+    cp "${desktop-file-utils}/bin/desktop-file-validate" "$out/bin"
+
+    wrapProgram "$out/bin/appimagetool" \
+      --prefix PATH : "${stdenv.lib.makeBinPath [ file gnupg ]}"
+  '';
+
   checkInputs = [ gtest ];
   doCheck = false; # fails 1 out of 4 tests, I'm too lazy to debug why
 
diff --git a/pkgs/tools/package-management/appimagekit/nix.patch b/pkgs/tools/package-management/appimagekit/nix.patch
index 33b311ae492b..9725cef5ba7d 100644
--- a/pkgs/tools/package-management/appimagekit/nix.patch
+++ b/pkgs/tools/package-management/appimagekit/nix.patch
@@ -172,16 +172,3 @@ index cf5fd5c..4f48dbc 100644
  #include "shared.h"
  
  #if HAVE_LIBARCHIVE3 == 1 // CentOS
-diff --git a/src/appimagetool.c b/src/appimagetool.c
-index 69beaa1..b797ae6 100644
---- a/src/appimagetool.c
-+++ b/src/appimagetool.c
-@@ -348,7 +345,7 @@ void extract_arch_from_text(gchar *archname, const gchar* sourcename, bool* arch
- void guess_arch_of_file(const gchar *archfile, bool* archs) {
-     char line[PATH_MAX];
-     char command[PATH_MAX];
--    sprintf(command, "/usr/bin/file -L -N -b %s", archfile);
-+    sprintf(command, "file -L -N -b %s", archfile);
-     FILE* fp = popen(command, "r");
-     if (fp == NULL)
-         die("Failed to run file command");
