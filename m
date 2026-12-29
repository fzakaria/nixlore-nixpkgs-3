From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] eigen: add {pkg,cmake}ConfigModules and tests
Date: Tue, 29 Dec 2026 01:02:29 +0000
Message-ID: <608758.patch.48e710b0dafe@nixpkgs.nixlore.dev>
In-Reply-To: <608758@nixpkgs.nixlore.dev>
References: <608758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608758/commits/48e710b0dafe1253e28d457cf1fc351654a60b40
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ei/eigen/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/ei/eigen/package.nix b/pkgs/by-name/ei/eigen/package.nix
index 7700878c1122..14b93f732865 100644
--- a/pkgs/by-name/ei/eigen/package.nix
+++ b/pkgs/by-name/ei/eigen/package.nix
@@ -10,6 +10,9 @@
 
   # nativeCheckInputs
   ctestCheckHook,
+
+  # passthru
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -49,6 +52,15 @@ stdenv.mkDerivation (finalAttrs: {
   # too many flaky tests
   doCheck = false;
 
+  passthru.tests = {
+    pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+    };
+    cmake-config = testers.hasCmakeConfigModules {
+      package = finalAttrs.finalPackage;
+    };
+  };
+
   __structuredAttrs = true;
 
   meta = {
@@ -59,5 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
       raskin
     ];
     platforms = lib.platforms.unix;
+    pkgConfigModules = [ "eigen3" ];
+    cmakeConfigModules = [ "Eigen3" ];
   };
 })
