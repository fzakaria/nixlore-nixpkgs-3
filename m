From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/19] qt6.qtshadertools: add comment for consistency
Date: Sun, 09 Aug 2026 12:12:18 +0000
Message-ID: <550761.patch.02f826c4ccbb@nixpkgs.nixlore.dev>
In-Reply-To: <550761@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761/commits/02f826c4ccbb2d992fc96aec3c6f5cb3d5f74e74
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260809121218.R6kiQ-5TWrYL4u-qg-g0LnN4-OhhF5sFU30NywCK4-U@z>

---
 pkgs/development/libraries/qt-6/modules/qtshadertools.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/qt-6/modules/qtshadertools.nix b/pkgs/development/libraries/qt-6/modules/qtshadertools.nix
index 0d8c8111f328..c7180c931fbe 100644
--- a/pkgs/development/libraries/qt-6/modules/qtshadertools.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtshadertools.nix
@@ -9,6 +9,7 @@
 qtModule {
   pname = "qtshadertools";
   propagatedBuildInputs = [ qtbase ];
+  # Conditional is required to prevent infinite recursion during a cross build
   cmakeFlags = lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
     "-DQt6ShaderToolsTools_DIR=${pkgsBuildBuild.qt6.qtshadertools}/lib/cmake/Qt6ShaderToolsTools"
   ];
