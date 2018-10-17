From: "Pavel Platto" <hinidu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Unity3D: clean up rpath
Date: Wed, 17 Oct 2018 20:25:45 +0000
Message-ID: <48643.patch.d3f143fc27ad@nixpkgs.nixlore.dev>
In-Reply-To: <48643@nixpkgs.nixlore.dev>
References: <48643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48643/commits/d3f143fc27ade734ee5b5b89c01cab3770cf7f7f
X-GitHub-Login: Hinidu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/unity3d/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/unity3d/default.nix b/pkgs/development/tools/unity3d/default.nix
index 99592f5e6057..55ec431e8f08 100644
--- a/pkgs/development/tools/unity3d/default.nix
+++ b/pkgs/development/tools/unity3d/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchurl, makeWrapper, file, getopt
+{ stdenv, lib, fetchurl, makeWrapper, coreutils, file, getopt, gnugrep, gnused
 , gtk2, gdk_pixbuf, glib, libGLU, nss, nspr, udev, tbb
 , alsaLib, GConf, cups, libcap, fontconfig, freetype, pango
 , cairo, dbus, expat, zlib, libpng12, nodejs, gnutar, gcc, gcc_32bit
@@ -31,7 +31,7 @@ in stdenv.mkDerivation rec {
 
   nosuidLib = ./unity-nosuid.c;
 
-  nativeBuildInputs = [ makeWrapper file getopt ];
+  nativeBuildInputs = [ makeWrapper coreutils file getopt gnugrep gnused ];
 
   outputs = [ "out" ];
 
@@ -70,9 +70,9 @@ in stdenv.mkDerivation rec {
           intp="$(cat $NIX_CC/nix-support/dynamic-linker)"
         fi
 
-        oldRpath="$(patchelf --print-rpath "$1")"
-        # Always search at least for libraries in origin directory.
-        rpath="''${oldRpath:-\$ORIGIN}:$rpath"
+        # Save origin-relative parts of rpath.
+        originRpath="$(patchelf --print-rpath "$1" | sed "s/:/\n/g" | grep "^\$ORIGIN" | paste -sd ":" - || echo "")"
+        rpath="$originRpath:$rpath"
         if [[ "$ftype" =~ LSB\ shared ]]; then
           patchelf \
             --set-rpath "$rpath" \
