From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 056/100] qt4: fix for structured attrs
Date: Sun, 27 Oct 2019 10:49:30 +0000
Message-ID: <72074.patch.a08512f5efe0@nixpkgs.nixlore.dev>
In-Reply-To: <72074@nixpkgs.nixlore.dev>
References: <72074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72074/commits/a08512f5efe08ca32e3bf8e99c8027e6e9ae24ad
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/qt-4.x/4.8/default.nix          | 23 ++++++++++---------
 .../libraries/qt-4.x/4.8/qmake-hook.sh        |  2 +-
 2 files changed, 13 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/libraries/qt-4.x/4.8/default.nix b/pkgs/development/libraries/qt-4.x/4.8/default.nix
index a880a78cb250..68d802415ac7 100644
--- a/pkgs/development/libraries/qt-4.x/4.8/default.nix
+++ b/pkgs/development/libraries/qt-4.x/4.8/default.nix
@@ -126,17 +126,18 @@ stdenv.mkDerivation rec {
 
   preConfigure = ''
     export LD_LIBRARY_PATH="`pwd`/lib''${LD_LIBRARY_PATH:+:}$LD_LIBRARY_PATH"
-    configureFlags+="
-      -docdir $out/share/doc/${name}
-      -plugindir $out/lib/qt4/plugins
-      -importdir $out/lib/qt4/imports
-      -examplesdir $TMPDIR/share/doc/${name}/examples
-      -demosdir $TMPDIR/share/doc/${name}/demos
-      -datadir $out/share/${name}
-      -translationdir $out/share/${name}/translations
-      --jobs=$NIX_BUILD_CORES
-    "
     unset LD # Makefile uses gcc for linking; setting LD interferes
+
+    configureFlags+=(
+      "-docdir" "''${out}/share/doc/${name}"
+      "-plugindir" "''${out}/lib/qt4/plugins"
+      "-importdir" "''${out}/lib/qt4/imports"
+      "-examplesdir" "''${TMPDIR}/share/doc/${name}/examples"
+      "-demosdir" "''${TMPDIR}/share/doc/${name}/demos"
+      "-datadir" "''${out}/share/${name}"
+      "-translationdir" "''${out}/share/${name}/translations"
+      "--jobs=''${NIX_BUILD_CORES}"
+    )
   '' + lib.optionalString stdenv.cc.isClang ''
     sed -i 's/QMAKE_CC = gcc/QMAKE_CC = clang/' mkspecs/common/g++-base.conf
     sed -i 's/QMAKE_CXX = g++/QMAKE_CXX = clang++/' mkspecs/common/g++-base.conf
@@ -199,7 +200,7 @@ stdenv.mkDerivation rec {
   buildInputs =
     [ cups # Qt dlopen's libcups instead of linking to it
       postgresql sqlite libjpeg libmng libtiff icu ]
-    ++ lib.optionals (libmysqlclient != null) [ libmysqlclient ]
+    ++ lib.optional (libmysqlclient != null) libmysqlclient
     ++ lib.optionals gtkStyle [ gtk2 gdk-pixbuf ]
     ++ lib.optionals stdenv.isDarwin [ ApplicationServices OpenGL Cocoa AGL libcxx libobjc ];
 
diff --git a/pkgs/development/libraries/qt-4.x/4.8/qmake-hook.sh b/pkgs/development/libraries/qt-4.x/4.8/qmake-hook.sh
index f288e99dd12a..f6643747925b 100644
--- a/pkgs/development/libraries/qt-4.x/4.8/qmake-hook.sh
+++ b/pkgs/development/libraries/qt-4.x/4.8/qmake-hook.sh
@@ -1,7 +1,7 @@
 qmakeConfigurePhase() {
     runHook preConfigure
 
-    $QMAKE PREFIX=$out $qmakeFlags
+    $QMAKE PREFIX=$out "${qmakeFlags[@]}"
 
     if ! [[ -v enableParallelBuilding ]]; then
         enableParallelBuilding=1
