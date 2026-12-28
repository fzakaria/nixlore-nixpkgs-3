From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] toppra: modernize
Date: Mon, 28 Dec 2026 02:57:47 +0000
Message-ID: <608317.patch.ceea5072dba7@nixpkgs.nixlore.dev>
In-Reply-To: <608317@nixpkgs.nixlore.dev>
References: <608317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608317/commits/ceea5072dba7c2eb0628dfa8bb7f6d11435053a9
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/toppra/package.nix | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/to/toppra/package.nix b/pkgs/by-name/to/toppra/package.nix
index aecfad10fe11..fcbe07578434 100644
--- a/pkgs/by-name/to/toppra/package.nix
+++ b/pkgs/by-name/to/toppra/package.nix
@@ -16,6 +16,9 @@
 
   # checkInputs
   gtest,
+
+  nix-update-script,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -47,13 +50,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     python3Packages.boost
-    eigen
     glpk
     msgpack-cxx
-    pinocchio
     qpoases
   ];
 
+  propagatedBuildInputs = [
+    eigen
+    pinocchio
+  ];
+
   checkInputs = [
     gtest
   ];
@@ -75,6 +81,15 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
   __structuredAttrs = true;
 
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
     description = "Robotic motion planning library";
     homepage = "https://github.com/hungpham2511/toppra";
@@ -82,5 +97,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ nim65s ];
     platforms = lib.platforms.all;
+    cmakeConfigModules = [ "toppra" ];
   };
 })
