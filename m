From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/24] Replace cross conditionals with stdenv.isCross*.
Date: Sun, 12 Apr 2015 06:45:31 +0000
Message-ID: <7334.patch.4080918185c5@nixpkgs.nixlore.dev>
In-Reply-To: <7334@nixpkgs.nixlore.dev>
References: <7334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7334/commits/4080918185c53e5d1eca23ce9dd598c46642255d
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As promised in the previous commit, this should finally get rid off all
the repetitive mess and should lead to much more readable package
definitions.

There are still some leftovers from the old mingw32 stuff, which I
didn't replace, because they're quite old and probably unused.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 pkgs/development/interpreters/lua-5/5.2.nix         | 12 +++++-------
 pkgs/development/libraries/SDL/default.nix          |  6 ++----
 pkgs/development/libraries/cairo/default.nix        |  3 +--
 pkgs/development/libraries/gettext/default.nix      |  2 +-
 pkgs/development/libraries/glew/default.nix         |  4 ++--
 pkgs/development/libraries/gtk+/2.x.nix             |  7 ++-----
 pkgs/development/libraries/gtk+/3.x.nix             |  5 +----
 pkgs/development/libraries/harfbuzz/default.nix     |  3 +--
 pkgs/development/libraries/libgcrypt/1.6.nix        |  4 +---
 pkgs/development/libraries/libpng/12.nix            |  2 +-
 pkgs/development/libraries/libunistring/default.nix |  5 +----
 pkgs/development/libraries/libvpx/default.nix       |  9 +++------
 pkgs/development/libraries/libvpx/git.nix           |  9 +++------
 pkgs/development/libraries/libxml2/default.nix      |  2 +-
 pkgs/development/libraries/openssl/default.nix      |  2 +-
 pkgs/development/libraries/pango/default.nix        |  4 +---
 pkgs/development/libraries/pcre/default.nix         |  2 +-
 pkgs/development/libraries/qt-4.x/4.8/default.nix   |  8 +++-----
 pkgs/development/libraries/webkitgtk/default.nix    |  2 +-
 pkgs/development/libraries/zlib/default.nix         |  4 ++--
 pkgs/os-specific/windows/wxMSW-2.8/default.nix      |  2 +-
 pkgs/tools/graphics/optipng/default.nix             |  2 +-
 pkgs/top-level/all-packages.nix                     |  4 ++--
 23 files changed, 38 insertions(+), 65 deletions(-)

diff --git a/pkgs/development/interpreters/lua-5/5.2.nix b/pkgs/development/interpreters/lua-5/5.2.nix
index 1812ccbf7d6e..b2d6a85ac87b 100644
--- a/pkgs/development/interpreters/lua-5/5.2.nix
+++ b/pkgs/development/interpreters/lua-5/5.2.nix
@@ -54,10 +54,7 @@ stdenv.mkDerivation rec {
     EOF
   '';
 
-  crossAttrs = let
-    isMingw = stdenv.cross.libc == "msvcrt";
-    isDarwin = stdenv.cross.libc == "libSystem";
-  in {
+  crossAttrs = {
     configurePhase = ''
       makeFlagsArray=(
         INSTALL_TOP=$out
@@ -67,19 +64,20 @@ stdenv.mkDerivation rec {
         RANLIB=${stdenv.cross.config}-ranlib
         V=${luaversion}
         R=${version}
-        ${if isMingw then "mingw" else stdenv.lib.optionalString isDarwin ''
+        ${if stdenv.isCrossWin then "mingw"
+          else stdenv.lib.optionalString stdenv.isCrossDarwin ''
         AR="${stdenv.cross.config}-ar rcu"
         macosx
         ''}
       )
-    '' + stdenv.lib.optionalString isMingw ''
+    '' + stdenv.lib.optionalString stdenv.isCrossWin ''
       installFlagsArray=(
         TO_BIN="lua.exe luac.exe"
         TO_LIB="liblua.a lua52.dll"
         INSTALL_DATA="cp -d"
       )
     '';
-  } // stdenv.lib.optionalAttrs isDarwin {
+  } // stdenv.lib.optionalAttrs stdenv.isCrossDarwin {
     postPatch = ''
       sed -i -e 's/-Wl,-soname[^ ]* *//' src/Makefile
     '';
diff --git a/pkgs/development/libraries/SDL/default.nix b/pkgs/development/libraries/SDL/default.nix
index 6d6148e092a9..7c59ccdad5db 100644
--- a/pkgs/development/libraries/SDL/default.nix
+++ b/pkgs/development/libraries/SDL/default.nix
@@ -29,9 +29,7 @@ stdenv.mkDerivation rec {
     stdenv.lib.optional alsaSupport alsaLib ++
     stdenv.lib.optional pulseaudioSupport pulseaudio;
 
-  buildInputs = let
-    notMingw = !(stdenv ? cross) || stdenv.cross.libc != "msvcrt";
-  in stdenv.lib.optional notMingw audiofile;
+  buildInputs = stdenv.lib.optional (!stdenv.isCrossWin) audiofile;
 
   nativeBuildInputs = [ pkgconfig ] ++
     stdenv.lib.optional openglSupport [ mesa ];
@@ -58,7 +56,7 @@ stdenv.mkDerivation rec {
     sha1 = "3137feb503a89a8d606405373905b92dcf7e293b";
   }) ];
 
-  crossAttrs =stdenv.lib.optionalAttrs (stdenv.cross.libc == "libSystem") {
+  crossAttrs =stdenv.lib.optionalAttrs stdenv.isCrossDarwin {
     patches = let
       f = rev: sha256: fetchurl {
         url = "http://hg.libsdl.org/SDL/raw-rev/${rev}";
diff --git a/pkgs/development/libraries/cairo/default.nix b/pkgs/development/libraries/cairo/default.nix
index 9b32a73bb3c1..db6f5114dc6b 100644
--- a/pkgs/development/libraries/cairo/default.nix
+++ b/pkgs/development/libraries/cairo/default.nix
@@ -10,7 +10,6 @@ assert glSupport -> mesa_noglu != null;
 
 let
   inherit (stdenv.lib) optional optionals optionalAttrs;
-  isCrossWin = stdenv ? cross && stdenv.cross.libc == "msvcrt";
 
 in stdenv.mkDerivation rec {
   name = "cairo-1.14.0";
@@ -42,7 +41,7 @@ in stdenv.mkDerivation rec {
     ++ optional pdfSupport "--enable-pdf"
     ;
 
-  crossAttrs = optionalAttrs isCrossWin {
+  crossAttrs = optionalAttrs stdenv.isCrossWin {
     propagatedBuildInputs = [
       pixman.crossDrv fontconfig.crossDrv glib.crossDrv zlib.crossDrv
       libpng.crossDrv
diff --git a/pkgs/development/libraries/gettext/default.nix b/pkgs/development/libraries/gettext/default.nix
index cfa85106b677..8bf30765558b 100644
--- a/pkgs/development/libraries/gettext/default.nix
+++ b/pkgs/development/libraries/gettext/default.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation (rec {
 
   crossAttrs = {
     buildInputs = stdenv.lib.optional (
-      stdenv ? cross && stdenv.cross.libc != "msvcrt" &&
+      !stdenv.isCrossWin &&
       stdenv ? ccCross && stdenv.ccCross.libc ? libiconv
     ) stdenv.ccCross.libc.libiconv.crossDrv;
     # Gettext fails to guess the cross compiler
diff --git a/pkgs/development/libraries/glew/default.nix b/pkgs/development/libraries/glew/default.nix
index 5127311e7c91..9c64e8c6774f 100644
--- a/pkgs/development/libraries/glew/default.nix
+++ b/pkgs/development/libraries/glew/default.nix
@@ -39,8 +39,8 @@ stdenv.mkDerivation rec {
     "LD=${stdenv.cross.config}-gcc"
     "AR=${stdenv.cross.config}-ar"
     "STRIP="
-  ] ++ optional (stdenv.cross.libc == "msvcrt") "SYSTEM=mingw"
-    ++ optional (stdenv.cross.libc == "libSystem") "SYSTEM=darwin";
+  ] ++ optional stdenv.isCrossWin    "SYSTEM=mingw"
+    ++ optional stdenv.isCrossDarwin "SYSTEM=darwin";
 
   meta = with stdenv.lib; {
     description = "An OpenGL extension loading library for C(++)";
diff --git a/pkgs/development/libraries/gtk+/2.x.nix b/pkgs/development/libraries/gtk+/2.x.nix
index b3e40d2b336f..3d3e0d471ef0 100644
--- a/pkgs/development/libraries/gtk+/2.x.nix
+++ b/pkgs/development/libraries/gtk+/2.x.nix
@@ -7,10 +7,7 @@
 assert xineramaSupport -> xlibs.libXinerama != null;
 assert cupsSupport -> cups != null;
 
-let
-  isCrossWin = stdenv ? cross && stdenv.cross.libc == "msvcrt";
-
-in stdenv.mkDerivation rec {
+stdenv.mkDerivation rec {
   name = "gtk+-2.24.27";
 
   src = fetchurl {
@@ -32,7 +29,7 @@ in stdenv.mkDerivation rec {
     ++ optionals stdenv.isDarwin [ x11 libXdamage ]
     ++ libintlOrEmpty
     ++ optional xineramaSupport libXinerama
-    ++ optional (cupsSupport && !isCrossWin) cups;
+    ++ optional (cupsSupport && !stdenv.isCrossWin) cups;
 
   configureFlags = if stdenv.isDarwin
     then "--disable-glibtest --disable-introspection --disable-visibility"
diff --git a/pkgs/development/libraries/gtk+/3.x.nix b/pkgs/development/libraries/gtk+/3.x.nix
index 70ffc1f773b6..bd7f8700c2a7 100644
--- a/pkgs/development/libraries/gtk+/3.x.nix
+++ b/pkgs/development/libraries/gtk+/3.x.nix
@@ -12,9 +12,6 @@ let
   ver_maj = "3.12";
   ver_min = "2";
   version = "${ver_maj}.${ver_min}";
-
-  isCrossWin = stdenv ? cross && stdenv.cross.libc == "msvcrt";
-
 in
 stdenv.mkDerivation rec {
   name = "gtk+3-${version}";
@@ -34,7 +31,7 @@ stdenv.mkDerivation rec {
     ++ optionals stdenv.isLinux [ wayland ]
     ++ optional stdenv.isDarwin x11
     ++ optional xineramaSupport libXinerama
-    ++ optional (cupsSupport && !isCrossWin) cups;
+    ++ optional (cupsSupport && !stdenv.isCrossWin) cups;
 
   # demos fail to install, no idea where's the problem
   preConfigure = "sed '/^SRC_SUBDIRS /s/demos//' -i Makefile.in";
diff --git a/pkgs/development/libraries/harfbuzz/default.nix b/pkgs/development/libraries/harfbuzz/default.nix
index 5b419f7f96ef..146869c24797 100644
--- a/pkgs/development/libraries/harfbuzz/default.nix
+++ b/pkgs/development/libraries/harfbuzz/default.nix
@@ -8,8 +8,7 @@
 # (icu is a ~30 MB dependency, the rest is very small in comparison)
 
 let
-  isCrossWin = stdenv ? cross && stdenv.cross.libc == "msvcrt";
-  useGraphite2 = withGraphite2 && !isCrossWin;
+  useGraphite2 = withGraphite2 && !stdenv.isCrossWin;
 
 in stdenv.mkDerivation rec {
   name = "harfbuzz-0.9.40";
diff --git a/pkgs/development/libraries/libgcrypt/1.6.nix b/pkgs/development/libraries/libgcrypt/1.6.nix
index 39160675a2a8..7e09fba6957e 100644
--- a/pkgs/development/libraries/libgcrypt/1.6.nix
+++ b/pkgs/development/libraries/libgcrypt/1.6.nix
@@ -18,9 +18,7 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
-  crossAttrs = let
-    isCross64 = stdenv.cross.config == "x86_64-w64-mingw32";
-  in stdenv.lib.optionalAttrs isCross64 {
+  crossAttrs = stdenv.lib.optionalAttrs stdenv.isCross64 {
     configureFlags = [ "--disable-asm" "--disable-padlock-support" ];
   };
 
diff --git a/pkgs/development/libraries/libpng/12.nix b/pkgs/development/libraries/libpng/12.nix
index fae6f9ba5564..c459cce72d58 100644
--- a/pkgs/development/libraries/libpng/12.nix
+++ b/pkgs/development/libraries/libpng/12.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
 
   passthru = { inherit zlib; };
 
-  crossAttrs = stdenv.lib.optionalAttrs (stdenv.cross.libc == "libSystem") {
+  crossAttrs = stdenv.lib.optionalAttrs stdenv.isCrossDarwin {
     propagatedBuildInputs = [];
     passthru = {};
   };
diff --git a/pkgs/development/libraries/libunistring/default.nix b/pkgs/development/libraries/libunistring/default.nix
index 667d620c501c..8d38a458289f 100644
--- a/pkgs/development/libraries/libunistring/default.nix
+++ b/pkgs/development/libraries/libunistring/default.nix
@@ -11,10 +11,7 @@ stdenv.mkDerivation (rec {
   patches = stdenv.lib.optional stdenv.isDarwin [ ./clang.patch ];
 
   propagatedBuildInputs =
-    stdenv.lib.optional ((! (stdenv ? glibc))
-                         || (stdenv ? cross &&
-                             stdenv.cross.config == "i686-pc-mingw32"))
-     libiconv;
+    stdenv.lib.optional ((! (stdenv ? glibc)) || stdenv.isCrossWin) libiconv;
 
   # XXX: There are test failures on non-GNU systems, see
   # http://lists.gnu.org/archive/html/bug-libunistring/2010-02/msg00004.html .
diff --git a/pkgs/development/libraries/libvpx/default.nix b/pkgs/development/libraries/libvpx/default.nix
index a7c80077e799..9ad906e17a1e 100644
--- a/pkgs/development/libraries/libvpx/default.nix
+++ b/pkgs/development/libraries/libvpx/default.nix
@@ -147,10 +147,7 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  crossAttrs = let
-    isCygwin = stdenv.cross.libc == "msvcrt";
-    isDarwin = stdenv.cross.libc == "libSystem";
-  in {
+  crossAttrs = {
     dontSetConfigureCross = true;
     configureFlags = configureFlags ++ [
       #"--extra-cflags="
@@ -162,7 +159,7 @@ stdenv.mkDerivation rec {
       # See all_platforms: https://github.com/webmproject/libvpx/blob/master/configure
       # Darwin versions: 10.4=8, 10.5=9, 10.6=10, 10.7=11, 10.8=12, 10.9=13, 10.10=14
       "--force-target=${stdenv.cross.config}${(
-              if isDarwin then (
+              if stdenv.isCrossDarwin then (
                 if stdenv.cross.osxMinVersion == "10.9"  then "13"
                 else if stdenv.cross.osxMinVersion == "10.8"  then "12"
                 else if stdenv.cross.osxMinVersion == "10.7"  then "11"
@@ -170,7 +167,7 @@ stdenv.mkDerivation rec {
                 else if stdenv.cross.osxMinVersion == "10.5"  then "9"
                 else "8")
               else "")}-gcc"
-      (if isCygwin then "--enable-static-msvcrt" else "")
+      (if stdenv.isCrossWin then "--enable-static-msvcrt" else "")
     ];
   };
 
diff --git a/pkgs/development/libraries/libvpx/git.nix b/pkgs/development/libraries/libvpx/git.nix
index fd7f9150e1dc..ba50f44652e6 100644
--- a/pkgs/development/libraries/libvpx/git.nix
+++ b/pkgs/development/libraries/libvpx/git.nix
@@ -165,10 +165,7 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  crossAttrs = let
-    isCygwin = stdenv.cross.libc == "msvcrt";
-    isDarwin = stdenv.cross.libc == "libSystem";
-  in {
+  crossAttrs = {
     dontSetConfigureCross = true;
     configureFlags = configureFlags ++ [
       #"--extra-cflags="
@@ -180,7 +177,7 @@ stdenv.mkDerivation rec {
       # See all_platforms: https://github.com/webmproject/libvpx/blob/master/configure
       # Darwin versions: 10.4=8, 10.5=9, 10.6=10, 10.7=11, 10.8=12, 10.9=13, 10.10=14
       "--force-target=${stdenv.cross.config}${(
-              if isDarwin then (
+              if stdenv.isCrossDarwin then (
                 if      stdenv.cross.osxMinVersion == "10.10" then "14"
                 else if stdenv.cross.osxMinVersion == "10.9"  then "13"
                 else if stdenv.cross.osxMinVersion == "10.8"  then "12"
@@ -189,7 +186,7 @@ stdenv.mkDerivation rec {
                 else if stdenv.cross.osxMinVersion == "10.5"  then "9"
                 else "8")
               else "")}-gcc"
-      (if isCygwin then "--enable-static-msvcrt" else "")
+      (if stdenv.isCrossWin then "--enable-static-msvcrt" else "")
     ];
   };
 
diff --git a/pkgs/development/libraries/libxml2/default.nix b/pkgs/development/libraries/libxml2/default.nix
index c4ff7dab347d..f9919b9a5367 100644
--- a/pkgs/development/libraries/libxml2/default.nix
+++ b/pkgs/development/libraries/libxml2/default.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation (rec {
 
   enableParallelBuilding = true;
 
-  crossAttrs = stdenv.lib.optionalAttrs (stdenv.cross.libc == "msvcrt") {
+  crossAttrs = stdenv.lib.optionalAttrs stdenv.isCrossWin {
     postPatch = ''
       sed -i 's/LIBXML_STATIC/_WIN32/g' include/libxml/xmlexports.h
     '';
diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index 70c57c3fa58d..1763f35906d4 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -9,7 +9,7 @@ let
     stdenv.cross;
 
   patchesCross = isCross: let
-    isDarwin = stdenv.isDarwin || (isCross && stdenv.cross.libc == "libSystem");
+    isDarwin = stdenv.isDarwin || stdenv.isCrossDarwin;
   in
     [ # Allow the location of the X509 certificate file (the CA
       # bundle) to be set through the environment variable
diff --git a/pkgs/development/libraries/pango/default.nix b/pkgs/development/libraries/pango/default.nix
index 99fd974ce412..c7b044434420 100644
--- a/pkgs/development/libraries/pango/default.nix
+++ b/pkgs/development/libraries/pango/default.nix
@@ -5,8 +5,6 @@
 let
   ver_maj = "1.36";
   ver_min = "8";
-
-  isCrossWin = stdenv ? cross && stdenv.cross.libc == "msvcrt";
 in
 stdenv.mkDerivation rec {
   name = "pango-${ver_maj}.${ver_min}";
@@ -21,7 +19,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ pkgconfig ];
 
   propagatedBuildInputs = [ glib cairo libpng fontconfig freetype harfbuzz ]
-    ++ libintlOrEmpty ++ stdenv.lib.optional (!isCrossWin) x11;
+    ++ libintlOrEmpty ++ stdenv.lib.optional (!stdenv.isCrossWin) x11;
 
   enableParallelBuilding = true;
 
diff --git a/pkgs/development/libraries/pcre/default.nix b/pkgs/development/libraries/pcre/default.nix
index 77d21abb6d25..edf7bbca7965 100644
--- a/pkgs/development/libraries/pcre/default.nix
+++ b/pkgs/development/libraries/pcre/default.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
     # XXX: test failure on Cygwin
     # we are running out of stack on both freeBSDs on Hydra
 
-  crossAttrs = optionalAttrs (stdenv.cross.libc == "msvcrt") {
+  crossAttrs = optionalAttrs stdenv.isCrossWin {
     buildInputs = [ windows.mingw_w64_pthreads.crossDrv ];
   };
 
diff --git a/pkgs/development/libraries/qt-4.x/4.8/default.nix b/pkgs/development/libraries/qt-4.x/4.8/default.nix
index 06ff3fe66d40..872c315a7f8c 100644
--- a/pkgs/development/libraries/qt-4.x/4.8/default.nix
+++ b/pkgs/development/libraries/qt-4.x/4.8/default.nix
@@ -142,9 +142,7 @@ stdenv.mkDerivation rec {
       src/gui/kernel/qt_cocoa_helpers_mac_p.h
   '';
 
-  crossAttrs = let
-    isMingw = stdenv.cross.libc == "msvcrt";
-  in {
+  crossAttrs = {
     # I've not tried any case other than i686-pc-mingw32.
     # -nomake tools:   it fails linking some asian language symbols
     # -no-svg: it fails to build on mingw64
@@ -154,7 +152,7 @@ stdenv.mkDerivation rec {
       -no-svg
       -make qmake -make libs -nomake tools
       -nomake demos -nomake examples -nomake docs
-    '' + optionalString isMingw " -xplatform win32-g++-4.6";
+    '' + optionalString stdenv.isCrossWin " -xplatform win32-g++-4.6";
     patches = [];
     preConfigure = ''
       sed -i -e 's/ g++/ ${stdenv.cross.config}-g++/' \
@@ -171,7 +169,7 @@ stdenv.mkDerivation rec {
     '';
     dontSetConfigureCross = true;
     dontStrip = true;
-  } // optionalAttrs isMingw {
+  } // optionalAttrs stdenv.isCrossWin {
     propagatedBuildInputs = [ ];
   };
 
diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
index ad13e967a231..002e4413a9fd 100644
--- a/pkgs/development/libraries/webkitgtk/default.nix
+++ b/pkgs/development/libraries/webkitgtk/default.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
   patches = [ ./finding-harfbuzz-icu.patch ];
 
   cmakeFlags = [ "-DPORT=GTK" ]
-    ++ optionals (stdenv ? cross && stdenv.cross.libc == "msvcrt") [
+    ++ optionals stdenv.isCrossWin [
       "-DCMAKE_SYSTEM_NAME=Windows"
     ];
 
diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
index 8a79806bf938..c634089181f0 100644
--- a/pkgs/development/libraries/zlib/default.nix
+++ b/pkgs/development/libraries/zlib/default.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation (rec {
 
   crossAttrs = {
     dontStrip = static;
-  } // stdenv.lib.optionalAttrs (stdenv.cross.libc == "msvcrt") {
+  } // stdenv.lib.optionalAttrs stdenv.isCrossWin {
     configurePhase=''
       installFlags="BINARY_PATH=$out/bin INCLUDE_PATH=$out/include LIBRARY_PATH=$out/lib"
     '';
@@ -36,7 +36,7 @@ stdenv.mkDerivation (rec {
       "-f" "win32/Makefile.gcc"
       "PREFIX=${stdenv.cross.config}-"
     ] ++ (if static then [] else [ "SHARED_MODE=1" ]);
-  } // stdenv.lib.optionalAttrs (stdenv.cross.libc == "libSystem") {
+  } // stdenv.lib.optionalAttrs stdenv.isCrossDarwin {
     makeFlags = [ "RANLIB=${stdenv.cross.config}-ranlib" ];
   };
 
diff --git a/pkgs/os-specific/windows/wxMSW-2.8/default.nix b/pkgs/os-specific/windows/wxMSW-2.8/default.nix
index 5c79460060ad..eb46e3a79a2b 100644
--- a/pkgs/os-specific/windows/wxMSW-2.8/default.nix
+++ b/pkgs/os-specific/windows/wxMSW-2.8/default.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchurl, compat24 ? false, compat26 ? true, unicode ? true,
 }:
 
-assert stdenv ? cross -> stdenv.cross.libc == "msvcrt";
+assert stdenv.isCrossWin;
 
 stdenv.mkDerivation {
   name = "wxMSW-2.8.11";
diff --git a/pkgs/tools/graphics/optipng/default.nix b/pkgs/tools/graphics/optipng/default.nix
index bc1f86e36612..f956872f2b04 100644
--- a/pkgs/tools/graphics/optipng/default.nix
+++ b/pkgs/tools/graphics/optipng/default.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
     configurePhase = ''
       ./configure -prefix="$out" --with-system-zlib --with-system-libpng
     '';
-    postInstall = optional (stdenv.cross.libc == "msvcrt") ''
+    postInstall = optional stdenv.isCrossWin ''
       mv "$out"/bin/optipng "$out"/bin/optipng.exe
     '';
   };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b69d9c417b19..54bc83724ab7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3398,8 +3398,8 @@ let
 
   gccCrossStageStatic = let
       libcCross1 =
-        if stdenv.cross.libc == "msvcrt" then windows.mingw_w64_headers
-        else if stdenv.cross.libc == "libSystem" then darwin.xcode
+        if stdenv.isCrossWin then windows.mingw_w64_headers
+        else if stdenv.isCrossDarwin then darwin.xcode
         else null;
     in
       wrapGCCCross {
