From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] casadi: add passthru.{tests.cmake-config,updateScript}
Date: Thu, 05 Nov 2026 19:58:45 +0000
Message-ID: <583763.patch.5c188c2f5fb9@nixpkgs.nixlore.dev>
In-Reply-To: <583763@nixpkgs.nixlore.dev>
References: <583763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583763/commits/5c188c2f5fb9b4d03557f5e44a02fad318fc84bc
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/casadi/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/ca/casadi/package.nix b/pkgs/by-name/ca/casadi/package.nix
index 9f7c8f47a425..c4060397f044 100644
--- a/pkgs/by-name/ca/casadi/package.nix
+++ b/pkgs/by-name/ca/casadi/package.nix
@@ -19,6 +19,7 @@
   llvmPackages,
   mumps,
   ninja,
+  nix-update-script,
   osqp,
   pkg-config,
   pythonSupport ? false,
@@ -31,6 +32,7 @@
   superscs,
   spral,
   swig,
+  testers,
   tinyxml-2,
   withUnfree ? false,
 }:
@@ -186,6 +188,15 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
   __structuredAttrs = true;
 
+  passthru = {
+    tests = {
+      cmake-config = testers.hasCmakeConfigModules {
+        package = finalAttrs.finalPackage;
+      };
+    };
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     description = "Symbolic framework for numeric optimization";
     longDescription = ''
@@ -201,5 +212,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.lgpl3Only;
     maintainers = with lib.maintainers; [ nim65s ];
     platforms = lib.platforms.all;
+    cmakeConfigModules = [ "casadi" ];
   };
 })
