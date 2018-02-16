From: "Kosyrev Serge" <serge.kosyrev@iohk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sayonara: address some review suggestions
Date: Fri, 16 Feb 2018 16:05:00 +0000
Message-ID: <35046.patch.a57a9d65887b@nixpkgs.nixlore.dev>
In-Reply-To: <35046@nixpkgs.nixlore.dev>
References: <35046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35046/commits/a57a9d65887bd501ea916f7749791b3d62e609da
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/sayonara/default.nix | 20 +++++---------------
 1 file changed, 5 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/audio/sayonara/default.nix b/pkgs/applications/audio/sayonara/default.nix
index f18d4bc3cb0d..1bf1a8b2c49e 100644
--- a/pkgs/applications/audio/sayonara/default.nix
+++ b/pkgs/applications/audio/sayonara/default.nix
@@ -11,9 +11,11 @@ stdenv.mkDerivation {
     sha256 = "1fl7zplnrrvbv1xm4g348bpd46jj39jvbm808hyjjq92i64wqg37";
   };
 
-  buildInputs = [ cmake qt5.qtbase qt5.qttools zlib taglib pkgconfig pcre gst_all_1.gstreamer gst_all_1.gst-plugins-base gst_all_1.gst-plugins-good gst_all_1.gst-plugins-ugly ];
-
-  postUnpack = "sourceRoot=\${sourceRoot}/";
+  nativeBuildInputs = [ cmake pkgconfig ];
+  buildInputs = with qt5; with gst_all_1;
+      [ gstreamer gst-plugins-base gst-plugins-good gst-plugins-ugly
+        pcre qtbase qttools taglib zlib
+      ];
 
   # CMake Error at src/GUI/Resources/Icons/cmake_install.cmake:49 (file):
   #   file cannot create directory: /usr/share/icons.  Maybe need administrative
@@ -33,18 +35,6 @@ stdenv.mkDerivation {
   #  #include <gst/app/gstappsink.h>
   NIX_CFLAGS_COMPILE = "-I${gst_all_1.gst-plugins-base.dev}/include/gstreamer-1.0";
 
-  configurePhase = ''
-    mkdir build
-    cd build
-    runHook preConfigure
-    cmake .. \
-      -DCMAKE_INSTALL_PREFIX=$out \
-      -DCMAKE_BUILD_TYPE=Release \
-      -DDESKTOPDIR=$out/share/applications \
-      -DICONDIR=$out/share/pixmaps
-    runHook postConfigure
-  '';
-
   meta = with stdenv.lib;
     { description = "Sayonara music player";
       homepage = https://sayonara-player.com/;
