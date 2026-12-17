From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] urdfdom: modernize, adopt
Date: Thu, 17 Dec 2026 21:22:34 +0000
Message-ID: <603937.patch.87829dd1607e@nixpkgs.nixlore.dev>
In-Reply-To: <603937@nixpkgs.nixlore.dev>
References: <603937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603937/commits/87829dd1607e961414946366de56e9b5eabb5567
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ur/urdfdom/package.nix | 21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ur/urdfdom/package.nix b/pkgs/by-name/ur/urdfdom/package.nix
index 5952e88d7efc..d594f4123947 100644
--- a/pkgs/by-name/ur/urdfdom/package.nix
+++ b/pkgs/by-name/ur/urdfdom/package.nix
@@ -8,6 +8,8 @@
   tinyxml-2,
   console-bridge,
   urdfdom-headers,
+  testers,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -37,11 +39,28 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   propagatedBuildInputs = [ urdfdom-headers ];
 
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
+    changelog = "https://github.com/ros/urdfdom/blob/rolling/CHANGELOG.rst";
     description = "Provides core data structures and a simple XML parser for populating the class data structures from an URDF file";
     homepage = "https://github.com/ros/urdfdom";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ lopsided98 ];
+    maintainers = with lib.maintainers; [
+      lopsided98
+      nim65s
+    ];
     platforms = lib.platforms.all;
+    cmakeConfigModules = [ "urdfdom" ];
   };
 })
