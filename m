From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 52/52] gd: fix darwin build
Date: Thu, 14 Jul 2016 03:12:06 +0000
Message-ID: <16939.patch.a58448547298@nixpkgs.nixlore.dev>
In-Reply-To: <16939@nixpkgs.nixlore.dev>
References: <16939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16939/commits/a584485472988ed2addf133007286dde700cbabe
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Clang has needs to have the "unused-command-line-argument" flag not
error to build correctly. Also, libtool has some issues with the version
format used by libgd so libtool.patch is necessary for now. This should
be removed once dd6615fd138e53656a7883015d4a6b2d02292b26 is included in
a libgd release.

see pr #16119
---
 pkgs/development/libraries/gd/default.nix   | 11 +++++++++++
 pkgs/development/libraries/gd/libtool.patch | 21 +++++++++++++++++++++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/libraries/gd/libtool.patch

diff --git a/pkgs/development/libraries/gd/default.nix b/pkgs/development/libraries/gd/default.nix
index f4386a22ffa1..1352dc8a36c7 100644
--- a/pkgs/development/libraries/gd/default.nix
+++ b/pkgs/development/libraries/gd/default.nix
@@ -20,6 +20,12 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ pkgconfig ];
+
+  patches = [
+    # TODO: remove once dd6615fd138e53656a7883015d4a6b2d02292b26
+    #       is included in a release
+    ./libtool.patch
+  ];
   buildInputs = [ zlib fontconfig freetype ];
   propagatedBuildInputs = [ libpng libjpeg libwebp libtiff libXpm ];
 
@@ -27,6 +33,11 @@ stdenv.mkDerivation rec {
 
   postFixup = ''moveToOutput "bin/gdlib-config" $dev'';
 
+  configureFlags = [
+    # necessary to prevent clang from erroring
+    "CFLAGS='-Wno-error=unused-command-line-argument'"
+  ];
+
   enableParallelBuilding = true;
 
   meta = with stdenv.lib; {
diff --git a/pkgs/development/libraries/gd/libtool.patch b/pkgs/development/libraries/gd/libtool.patch
new file mode 100644
index 000000000000..cd29740de0b1
--- /dev/null
+++ b/pkgs/development/libraries/gd/libtool.patch
@@ -0,0 +1,21 @@
+diff --git a/configure.ac b/configure.ac
+index a702d79..af4fb9f 100644
+--- a/configure.ac
++++ b/configure.ac
+@@ -38,10 +38,15 @@ AC_SUBST(GDLIB_VERSION)
+ # See http://www.gnu.org/software/libtool/manual/libtool.html#Updating-version-info
+ 
+ GDLIB_LT_CURRENT=3
++dnl This is the version where the soname (current above) changes.  We use it
++dnl to reset the revision base back to zero.  It's a bit of a pain, but some
++dnl systems restrict the revision range below to [0..255] (like OS X).
++GDLIB_PREV_MAJOR=2
++GDLIB_PREV_MINOR=2
+ dnl This isn't 100% correct, but it tends to be a close enough approximation
+ dnl for how we manage the codebase.  It's rare to do a release that doesn't
+ dnl modify the library since this project is centered around the library.
+-GDLIB_LT_REVISION=$(printf '%i%02i%02i' $GDLIB_MAJOR $GDLIB_MINOR $GDLIB_REVISION)
++GDLIB_LT_REVISION=$(( ((GDLIB_MAJOR - GDLIB_PREV_MAJOR) << 6) | ((GDLIB_MINOR - GDLIB_PREV_MINOR) << 3) | GDLIB_REVISION ))
+ GDLIB_LT_AGE=0
+ AC_SUBST(GDLIB_LT_CURRENT)
+ AC_SUBST(GDLIB_LT_REVISION)
\ No newline at end of file
