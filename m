From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freeglut: enable strictDeps, structuredAttrs, add cmakeConfigModules and test
Date: Fri, 25 Dec 2026 20:55:43 +0000
Message-ID: <607390.patch.ad364007c620@nixpkgs.nixlore.dev>
In-Reply-To: <607390@nixpkgs.nixlore.dev>
References: <607390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607390/commits/ad364007c6207630e9ed031c6c9d61351619e2df
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freeglut/package.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/freeglut/package.nix b/pkgs/by-name/fr/freeglut/package.nix
index 047ff3810142..f9473289410b 100644
--- a/pkgs/by-name/fr/freeglut/package.nix
+++ b/pkgs/by-name/fr/freeglut/package.nix
@@ -37,13 +37,24 @@ stdenv.mkDerivation (finalAttrs: {
     libGLU
   ];
 
+  strictDeps = true;
+
   cmakeFlags = lib.optionals stdenv.hostPlatform.isDarwin [
     "-DOPENGL_INCLUDE_DIR=${lib.getInclude libGLX}/include"
     "-DOPENGL_gl_LIBRARY:FILEPATH=${lib.getLib libGLX}/lib/libGL.dylib"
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
+
+  __structuredAttrs = true;
 
   meta = {
     description = "Create and manage windows containing OpenGL contexts";
@@ -58,6 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://freeglut.sourceforge.net/";
     license = lib.licenses.mit;
     pkgConfigModules = [ "glut" ];
+    cmakeConfigModules = [ "FreeGLUT" ];
     platforms = lib.platforms.all;
     maintainers = [ lib.maintainers.bjornfor ];
   };
