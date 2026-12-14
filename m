From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] proxsuite: add testers.hasCmakeConfigModules
Date: Mon, 14 Dec 2026 23:35:05 +0000
Message-ID: <602566.patch.f2024c0144d0@nixpkgs.nixlore.dev>
In-Reply-To: <602566@nixpkgs.nixlore.dev>
References: <602566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602566/commits/f2024c0144d07333652ef00fd863cf77deccd1c7
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proxsuite/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/proxsuite/package.nix b/pkgs/by-name/pr/proxsuite/package.nix
index 694c05b9e928..2b7bdf366d1c 100644
--- a/pkgs/by-name/pr/proxsuite/package.nix
+++ b/pkgs/by-name/pr/proxsuite/package.nix
@@ -22,7 +22,7 @@
   # checkInputs
   catch2_3,
   matio,
-
+  testers,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "proxsuite";
@@ -36,8 +36,8 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   outputs = [
-    "doc"
     "out"
+    "doc"
   ];
 
   cmakeFlags = jrl-cmakemodules.docsCmakeFlags ++ [
@@ -91,7 +91,14 @@ stdenv.mkDerivation (finalAttrs: {
   doCheck = true;
   pythonImportsCheck = [ "proxsuite" ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = {
+      cmake-config = testers.hasCmakeConfigModules {
+        package = finalAttrs.finalPackage;
+      };
+    };
+  };
 
   meta = {
     changelog = "https://github.com/Simple-Robotics/proxsuite/blob/${finalAttrs.src.tag}/CHANGELOG.md";
@@ -100,5 +107,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ nim65s ];
     platforms = lib.platforms.unix ++ lib.platforms.windows;
+    cmakeConfigModules = [ "proxsuite" ];
   };
 })
