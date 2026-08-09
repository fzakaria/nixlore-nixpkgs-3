From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/19] qt6.qttools: inherit withClang for the build platform tools
Date: Sun, 09 Aug 2026 12:12:24 +0000
Message-ID: <550761.patch.334bb28ef656@nixpkgs.nixlore.dev>
In-Reply-To: <550761@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761/commits/334bb28ef656bc3675fbf1ba38d5bafa12d5f938
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260809121224.ZWIq0RmWHB8pXy0q97_ftA7fWSTV4HrIuFwgC05XkK4@z>

The tools a cross build imports from the build platform have to come from
a build configured the same way: with clang enabled, upstream imports
Qt6::qdoc from the host instead of building it, and a qttools built
without clang does not export it in Qt6ToolsTools.

Assisted-by: Claude Opus 5 <noreply@anthropic.com>
---
 .../libraries/qt-6/modules/qttools/default.nix      | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qttools/default.nix b/pkgs/development/libraries/qt-6/modules/qttools/default.nix
index 79134fcef3b3..58b02aecc297 100644
--- a/pkgs/development/libraries/qt-6/modules/qttools/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qttools/default.nix
@@ -38,9 +38,18 @@ qtModule {
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ cups ];
 
   cmakeFlags =
+    let
+      # The tools imported from the build platform have to come from a build
+      # configured the same way: with clang enabled, Qt6ToolsTools is expected
+      # to export qdoc, which a build without clang does not provide.
+      qttoolsBuildBuild = pkgsBuildBuild.qt6.qttools.override {
+        inherit withClang;
+      };
+    in
+    # Conditional is required to prevent infinite recursion during a cross build
     lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
-      "-DQt6LinguistTools_DIR=${pkgsBuildBuild.qt6.qttools}/lib/cmake/Qt6LinguistTools"
-      "-DQt6ToolsTools_DIR=${pkgsBuildBuild.qt6.qttools}/lib/cmake/Qt6ToolsTools"
+      "-DQt6LinguistTools_DIR=${qttoolsBuildBuild}/lib/cmake/Qt6LinguistTools"
+      "-DQt6ToolsTools_DIR=${qttoolsBuildBuild}/lib/cmake/Qt6ToolsTools"
     ]
     ++ [
       (lib.cmakeBool "FEATURE_clang" withClang)
