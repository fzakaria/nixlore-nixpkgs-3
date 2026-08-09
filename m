From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/19] qt6.qttools: set FEATURE_clang through lib.cmakeBool
Date: Sun, 09 Aug 2026 12:12:19 +0000
Message-ID: <550761.patch.c10cc42e8912@nixpkgs.nixlore.dev>
In-Reply-To: <550761@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761/commits/c10cc42e8912e8b25772e0a510c850bbbec6ae87
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260809121219.sDdETMup0FEkRBakGrvxReEiXHMKpFyRLMirdls_4Ho@z>

Pass the feature flag unconditionally instead of only when withClang is set,
so that the build states explicitly whether clang support is wanted rather
than leaving cmake to auto-detect it.
---
 pkgs/development/libraries/qt-6/modules/qttools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qttools/default.nix b/pkgs/development/libraries/qt-6/modules/qttools/default.nix
index c81cb2ac55fa..79134fcef3b3 100644
--- a/pkgs/development/libraries/qt-6/modules/qttools/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qttools/default.nix
@@ -42,8 +42,8 @@ qtModule {
       "-DQt6LinguistTools_DIR=${pkgsBuildBuild.qt6.qttools}/lib/cmake/Qt6LinguistTools"
       "-DQt6ToolsTools_DIR=${pkgsBuildBuild.qt6.qttools}/lib/cmake/Qt6ToolsTools"
     ]
-    ++ lib.optionals withClang [
-      "-DFEATURE_clang=ON"
+    ++ [
+      (lib.cmakeBool "FEATURE_clang" withClang)
     ];
 
   postInstall = ''
