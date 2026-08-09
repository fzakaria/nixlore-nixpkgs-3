From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/19] qt6.qtquickeffectmaker: move towards fixing cross-compilation
Date: Sun, 09 Aug 2026 12:12:15 +0000
Message-ID: <550761.patch.d5e9493c01d7@nixpkgs.nixlore.dev>
In-Reply-To: <550761@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761/commits/d5e9493c01d7ad780f3ed996119babe87db3bb32
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260809121215.5Sv6phkbND7PydnwJ423IJYjsoOXJ9KuFvQx535qhTI@z>

---
 .../libraries/qt-6/modules/qtquickeffectmaker.nix   | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/libraries/qt-6/modules/qtquickeffectmaker.nix b/pkgs/development/libraries/qt-6/modules/qtquickeffectmaker.nix
index f71c891e5f8f..c23a4e323fae 100644
--- a/pkgs/development/libraries/qt-6/modules/qtquickeffectmaker.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtquickeffectmaker.nix
@@ -1,7 +1,10 @@
 {
   qtModule,
+  lib,
+  stdenv,
   qtbase,
   qtquick3d,
+  pkgsBuildBuild,
 }:
 
 qtModule {
@@ -10,5 +13,15 @@ qtModule {
     qtbase
     qtquick3d
   ];
+
+  # Still doesn't cross-compile, because it's blocked explicitly:
+  # "Skipping the build as the condition "NOT CMAKE_CROSSCOMPILING" is not met."
+  cmakeFlags = [
+    "-DQt6ShaderToolsTools_DIR=${pkgsBuildBuild.qt6.qtshadertools}/lib/cmake/Qt6ShaderToolsTools"
+    "-DQt6QuickTools_DIR=${pkgsBuildBuild.qt6.qtdeclarative}/lib/cmake/Qt6QuickTools"
+  ];
+
+  # Upstream explicitly skips the build when CMAKE_CROSSCOMPILING is set
+  meta.broken = !lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform;
   meta.mainProgram = "qqem";
 }
