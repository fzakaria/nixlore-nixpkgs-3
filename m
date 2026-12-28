From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] rvgl-launcher: modernize
Date: Mon, 28 Dec 2026 00:56:13 +0000
Message-ID: <608285.patch.e7d05637903a@nixpkgs.nixlore.dev>
In-Reply-To: <608285@nixpkgs.nixlore.dev>
References: <608285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608285/commits/e7d05637903ae2928cc1033655330a3f0ced8633
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rv/rvgl-launcher/package.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/rv/rvgl-launcher/package.nix b/pkgs/by-name/rv/rvgl-launcher/package.nix
index 9c2bd0a08348..a24642ae50b1 100644
--- a/pkgs/by-name/rv/rvgl-launcher/package.nix
+++ b/pkgs/by-name/rv/rvgl-launcher/package.nix
@@ -5,6 +5,7 @@
   copyDesktopItems,
   makeDesktopItem,
   buildFHSEnv,
+  gitUpdater,
 }:
 
 let
@@ -48,6 +49,8 @@ let
       })
     ];
 
+    pythonImportsCheck = [ "rv_launcher" ];
+
     meta = {
       description = "Launcher and package manager for RVGL";
       longDescription = "RVGL Launcher is a cross-platform installer, launcher and package manager for RVGL";
@@ -61,7 +64,7 @@ let
   });
 
 in
-(buildFHSEnv {
+buildFHSEnv {
   # The launcher works well with the unwrapped section but the game itself when launched seems to require an FHS environment.
   pname = "rvgl-launcher";
   inherit (unwrapped) version meta;
@@ -89,11 +92,9 @@ in
 
   passthru = {
     inherit unwrapped;
+    updateScript = gitUpdater {
+      attrPath = "rvgl-launcher.unwrapped";
+      url = unwrapped.src.gitRepoUrl;
+    };
   };
-}).overrideAttrs
-  (
-    finalAttrs: previousAttrs: {
-      strictDeps = true;
-      __structuredAttrs = true;
-    }
-  )
+}
