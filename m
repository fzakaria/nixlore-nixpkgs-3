From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nomacs: add gsettings for gtk open dialogs
Date: Sun, 02 Apr 2017 23:34:16 +0000
Message-ID: <24580.patch.d79f5aa9b20f@nixpkgs.nixlore.dev>
In-Reply-To: <24580@nixpkgs.nixlore.dev>
References: <24580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24580/commits/d79f5aa9b20f34901f8a4697fff849b8ffcbc29d
X-GitHub-Login: ahmedtd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/nomacs/default.nix | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/graphics/nomacs/default.nix b/pkgs/applications/graphics/nomacs/default.nix
index 091bb5dd9328..b6adb4a6fcc3 100644
--- a/pkgs/applications/graphics/nomacs/default.nix
+++ b/pkgs/applications/graphics/nomacs/default.nix
@@ -3,6 +3,8 @@
 , cmake
 , makeWrapper
 , pkgconfig
+, wrapGAppsHook
+, gsettings_desktop_schemas
 
 , qtbase
 , qttools
@@ -27,13 +29,13 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  sourceRoot = "nomacs-3.4/ImageLounge";
+  sourceRoot = "${name}/ImageLounge";
 
   patches = [./fix-appdata-install.patch];
 
   nativeBuildInputs = [cmake
-                       makeWrapper
-                       pkgconfig];
+                       pkgconfig
+                       wrapGAppsHook];
 
   buildInputs = [qtbase
                  qttools
@@ -42,7 +44,8 @@ stdenv.mkDerivation rec {
                  opencv
                  libraw
                  libtiff
-                 quazip];
+                 quazip
+                 gsettings_desktop_schemas];
 
 
   cmakeFlags = ["-DENABLE_OPENCV=ON"
@@ -51,13 +54,11 @@ stdenv.mkDerivation rec {
                 "-DENABLE_QUAZIP=ON"
                 "-DUSE_SYSTEM_QUAZIP=ON"];
 
-  preFixup = "wrapProgram $out/bin/nomacs";
-
-  meta = {
+  meta = with stdenv.lib; {
     homepage = https://nomacs.org;
     description = "Qt-based image viewer";
-    maintainers = [stdenv.lib.maintainers.ahmedtd];
-    license = stdenv.lib.licenses.gpl3Plus;
+    maintainers = [maintainers.ahmedtd];
+    license = licenses.gpl3Plus;
     repositories.git = https://github.com/nomacs/nomacs.git;
     inherit (qtbase.meta) platforms;
   };
