From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] freeglut: add cmakeConfigModules and test
Date: Fri, 25 Dec 2026 20:55:44 +0000
Message-ID: <607390.patch.ea10b54c1280@nixpkgs.nixlore.dev>
In-Reply-To: <607390@nixpkgs.nixlore.dev>
References: <607390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607390/commits/ea10b54c1280e71cac68e58cacfe776d3c2051ab
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
