From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fatrop: modernize
Date: Mon, 28 Dec 2026 02:31:29 +0000
Message-ID: <608305.patch.979f21238c7b@nixpkgs.nixlore.dev>
In-Reply-To: <608305@nixpkgs.nixlore.dev>
References: <608305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608305/commits/979f21238c7b072feae3b2480acf3138b1d158a7
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fatrop/package.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fa/fatrop/package.nix b/pkgs/by-name/fa/fatrop/package.nix
index bdc2dae58589..0e912e3233cb 100644
--- a/pkgs/by-name/fa/fatrop/package.nix
+++ b/pkgs/by-name/fa/fatrop/package.nix
@@ -9,11 +9,15 @@
   llvmPackages,
   gtest,
   ctestCheckHook,
+  testers,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fatrop";
   version = "1.2.0";
+  __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "meco-group";
@@ -23,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [ cmake ];
-  buildInputs = [
+  propagatedBuildInputs = [
     blasfeo
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ llvmPackages.openmp ];
@@ -41,6 +45,15 @@ stdenv.mkDerivation (finalAttrs: {
     "LUFactorizationTest.transposedLUFactorization"
   ];
 
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = {
+      cmake-config = testers.hasCmakeConfigModules {
+        package = finalAttrs.finalPackage;
+      };
+    };
+  };
+
   meta = {
     description = "Nonlinear optimal control problem solver that aims to be fast, support a broad class of optimal control problems and achieve a high numerical robustness";
     homepage = "https://github.com/meco-group/fatrop";
@@ -49,5 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
       epl20
     ];
     maintainers = with lib.maintainers; [ nim65s ];
+    cmakeConfigModules = [ "fatrop" ];
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
   };
 })
