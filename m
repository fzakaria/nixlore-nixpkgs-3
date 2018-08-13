From: =?utf-8?q?Tor_Hedin_Br=C3=B8nner?= <torhedinbronner@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {qt4,qt3}: Fix breakage after eeb9837beba38e0f5c5e26357e478f74a7f6bc7c
Date: Mon, 13 Aug 2018 16:40:46 +0000
Message-ID: <44988.patch.34baf00b72ad@nixpkgs.nixlore.dev>
In-Reply-To: <44988@nixpkgs.nixlore.dev>
References: <44988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44988/commits/34baf00b72ad0932f6a2add6cee88d2e8b7bec8e
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- qt-4: Pass the correct configureFlags, in particular `mk` should prepend `no-`
  when `cond` is false.

- qt-3: simply revert the changes
---
 pkgs/development/libraries/qt-3/default.nix   | 51 ++++++++-----------
 .../libraries/qt-4.x/4.8/default.nix          |  8 +--
 2 files changed, 26 insertions(+), 33 deletions(-)

diff --git a/pkgs/development/libraries/qt-3/default.nix b/pkgs/development/libraries/qt-3/default.nix
index a3c91f9f307c..32841c9b9331 100644
--- a/pkgs/development/libraries/qt-3/default.nix
+++ b/pkgs/development/libraries/qt-3/default.nix
@@ -30,38 +30,31 @@ stdenv.mkDerivation {
   };
 
   nativeBuildInputs = [ which ];
-  buildInputs = [
-    xextproto
-  ] ++ stdenv.lib.optionals openglSupport [
-    libGLU_combined libXmu
-  ] ++ stdenv.lib.optionals xftSupport [
-    libXft libXft.freetype libXft.fontconfig
-  ] ++ stdenv.lib.optional xrenderSupport libXrender
-    ++ stdenv.lib.optional xineramaSupport libXinerama
-    ++ stdenv.lib.optional xrandrSupport libXrandr
-    ++ stdenv.lib.optional xineramaSupport libXinerama;
-
-  propagatedBuildInputs = [ libpng xlibsWrapper libXft libXrender zlib libjpeg ];
+  propagatedBuildInputs = [libpng xlibsWrapper libXft libXrender zlib libjpeg];
 
   hardeningDisable = [ "format" ];
 
-  configurePlatforms = [];
-  configureFlags = let
-    mk = cond: name: "-${stdenv.lib.optionalString cond "no-"}${name}";
-  in [
-    "-v"
-    "-system-zlib" "-system-libpng" "-system-libjpeg"
-    "-qt-gif"
-    (mk xftSupport "xft")
-    (mk xrenderSupport "xrender")
-    (mk xrandrSupport "xrandr")
-    (mk xineramaSupport "xinerama")
-    (mk threadSupport "thread")
-  ] ++ stdenv.lib.optionals mysqlSupport [
-    "-qt-sql-mysql"
-    "-L${mysql.connector-c}/lib/mysql"
-    "-I${mysql.connector-c}/include/mysql"
-  ] ++ stdenv.lib.optional openglSupport "-dlopen-opengl";
+  configureFlags = "
+    -v
+    -system-zlib -system-libpng -system-libjpeg
+    -qt-gif
+    -I${xextproto}/include
+    ${if openglSupport then "-dlopen-opengl
+      -L${libGLU_combined}/lib -I${libGLU_combined}/include
+      -L${libXmu.out}/lib -I${libXmu.dev}/include" else ""}
+    ${if threadSupport then "-thread" else "-no-thread"}
+    ${if xrenderSupport then "-xrender -L${libXrender.out}/lib -I${libXrender.dev}/include" else "-no-xrender"}
+    ${if xrandrSupport then "-xrandr
+      -L${libXrandr.out}/lib -I${libXrandr.dev}/include
+      -I${randrproto}/include" else "-no-xrandr"}
+    ${if xineramaSupport then "-xinerama -L${libXinerama.out}/lib -I${libXinerama.dev}/include" else "-no-xinerama"}
+    ${if cursorSupport then "-L${libXcursor.out}/lib -I${libXcursor.dev}/include" else ""}
+    ${if mysqlSupport then "-qt-sql-mysql -L${mysql.connector-c}/lib/mysql -I${mysql.connector-c}/include/mysql" else ""}
+    ${if xftSupport then "-xft
+      -L${libXft.out}/lib -I${libXft.dev}/include
+      -L${libXft.freetype.out}/lib -I${libXft.freetype.dev}/include
+      -L${libXft.fontconfig.lib}/lib -I${libXft.fontconfig.dev}/include" else "-no-xft"}
+  ";
 
   patches = [
     # Don't strip everything so we can get useful backtraces.
diff --git a/pkgs/development/libraries/qt-4.x/4.8/default.nix b/pkgs/development/libraries/qt-4.x/4.8/default.nix
index 463cb2938ede..f7ddf8ff780c 100644
--- a/pkgs/development/libraries/qt-4.x/4.8/default.nix
+++ b/pkgs/development/libraries/qt-4.x/4.8/default.nix
@@ -141,7 +141,7 @@ stdenv.mkDerivation rec {
 
   configurePlatforms = [];
   configureFlags = let
-    mk = cond: name: "-${lib.optionalString cond "no-"}${name}";
+    mk = cond: name: "-${lib.optionalString (!cond) "no-"}${name}";
     platformFlag =
       if stdenv.hostPlatform != stdenv.buildPlatform
       then "-xplatform"
@@ -167,9 +167,9 @@ stdenv.mkDerivation rec {
     "-make" "libs" "-make" "tools" "-make" "translations"
     "-no-phonon" (mk buildWebkit "webkit") (mk buildMultimedia "multimedia") "-audio-backend"
   ]) ++ [
-    (mk demos "make") "demos"
-    (mk examples "make") "examples"
-    (mk docs "make") "docs"
+    "-${if demos then "" else "no"}make" "demos"
+    "-${if examples then "" else "no"}make" "examples"
+    "-${if docs then "" else "no"}make" "docs"
   ] ++ lib.optional developerBuild "-developer-build"
     ++ lib.optionals stdenv.hostPlatform.isDarwin [ platformFlag "unsupported/macx-clang-libc++" ]
     ++ lib.optionals stdenv.hostPlatform.isWindows [ platformFlag "win32-g++-4.6" ];
