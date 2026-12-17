From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] urdfdom-headers: modernize, adopt
Date: Thu, 17 Dec 2026 21:22:33 +0000
Message-ID: <603937.patch.b4b0f703be77@nixpkgs.nixlore.dev>
In-Reply-To: <603937@nixpkgs.nixlore.dev>
References: <603937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603937/commits/b4b0f703be777499c232bb371323d3e27ae2bc12
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ur/urdfdom-headers/package.nix | 21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ur/urdfdom-headers/package.nix b/pkgs/by-name/ur/urdfdom-headers/package.nix
index dd7093239f63..85c5ea40f8fc 100644
--- a/pkgs/by-name/ur/urdfdom-headers/package.nix
+++ b/pkgs/by-name/ur/urdfdom-headers/package.nix
@@ -5,6 +5,8 @@
   fetchpatch,
   cmake,
   validatePkgConfig,
+  testers,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -31,11 +33,28 @@ stdenv.mkDerivation (finalAttrs: {
     validatePkgConfig
   ];
 
+  passthru = {
+    tests = {
+      cmake-config = testers.hasCmakeConfigModules {
+        package = finalAttrs.finalPackage;
+      };
+    };
+    updateScript = nix-update-script { };
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
   meta = {
+    changelog = "https://github.com/ros/urdfdom_headers/blob/rolling/CHANGELOG.rst";
     description = "URDF (U-Robot Description Format) headers provides core data structure headers for URDF";
     homepage = "https://github.com/ros/urdfdom_headers";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ lopsided98 ];
+    maintainers = with lib.maintainers; [
+      lopsided98
+      nim65s
+    ];
     platforms = lib.platforms.all;
+    cmakeConfigModules = [ "urdfdom_headers" ];
   };
 })
