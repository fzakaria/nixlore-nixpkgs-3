From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] daqp: add testers.hasCmakeConfigModules
Date: Wed, 16 Dec 2026 19:05:00 +0000
Message-ID: <603349.patch.0d140e4d6434@nixpkgs.nixlore.dev>
In-Reply-To: <603349@nixpkgs.nixlore.dev>
References: <603349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603349/commits/0d140e4d6434129c234d867da158c63b05d0b5ce
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/daqp/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/da/daqp/package.nix b/pkgs/by-name/da/daqp/package.nix
index f18725b4dcef..77b4dd4ccea8 100644
--- a/pkgs/by-name/da/daqp/package.nix
+++ b/pkgs/by-name/da/daqp/package.nix
@@ -5,6 +5,7 @@
   cmake,
   eigen,
   nix-update-script,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -34,7 +35,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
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
     changelog = "https://github.com/darnstrom/daqp/releases/tag/${finalAttrs.src.tag}";
@@ -46,5 +54,6 @@ stdenv.mkDerivation (finalAttrs: {
       renesat
     ];
     platforms = lib.platforms.unix ++ lib.platforms.windows;
+    cmakeConfigModules = [ "daqp" ];
   };
 })
