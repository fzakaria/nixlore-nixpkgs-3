From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] toppra: modernize
Date: Mon, 28 Dec 2026 02:57:47 +0000
Message-ID: <608317.patch.b504a9ccc586@nixpkgs.nixlore.dev>
In-Reply-To: <608317@nixpkgs.nixlore.dev>
References: <608317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608317/commits/b504a9ccc5861908e1492f8db4605025addafcca
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/toppra/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/to/toppra/package.nix b/pkgs/by-name/to/toppra/package.nix
index aecfad10fe11..4fdacd336714 100644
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
@@ -75,6 +78,15 @@ stdenv.mkDerivation (finalAttrs: {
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
@@ -82,5 +94,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ nim65s ];
     platforms = lib.platforms.all;
+    cmakeConfigModules = [ "toppra" ];
   };
 })
