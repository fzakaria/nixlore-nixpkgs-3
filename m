From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] freeglut: add cmakeConfigModules and test
Date: Sun, 27 Dec 2026 04:26:09 +0000
Message-ID: <607904.patch.0de9c215d1ef@nixpkgs.nixlore.dev>
In-Reply-To: <607904@nixpkgs.nixlore.dev>
References: <607904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607904/commits/0de9c215d1ef0df9fb32e2a6403d39d80b33c8c8
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also replace testMetaPkgConfig with hasPkgConfigModules for
consistency - no functional change.
---
 pkgs/by-name/fr/freeglut/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/freeglut/package.nix b/pkgs/by-name/fr/freeglut/package.nix
index 5ebfd6c962d7..08bd87099961 100644
--- a/pkgs/by-name/fr/freeglut/package.nix
+++ b/pkgs/by-name/fr/freeglut/package.nix
@@ -45,7 +45,14 @@ stdenv.mkDerivation (finalAttrs: {
     "-DFREEGLUT_BUILD_DEMOS:BOOL=OFF"
   ];
 
-  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+  passthru.tests = {
+    pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+    };
+    cmake-config = testers.hasCmakeConfigModules {
+      package = finalAttrs.finalPackage;
+    };
+  };
 
   meta = {
     description = "Create and manage windows containing OpenGL contexts";
@@ -60,6 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://freeglut.sourceforge.net/";
     license = lib.licenses.mit;
     pkgConfigModules = [ "glut" ];
+    cmakeConfigModules = [ "FreeGLUT" ];
     platforms = lib.platforms.all;
     maintainers = [ lib.maintainers.bjornfor ];
   };
