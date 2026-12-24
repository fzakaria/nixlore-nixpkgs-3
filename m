From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] treewide: adopt various XR/AR/VR packages and modules
Date: Thu, 24 Dec 2026 16:13:10 +0000
Message-ID: <606966.patch.0e26ac9d5d6c@nixpkgs.nixlore.dev>
In-Reply-To: <606966@nixpkgs.nixlore.dev>
References: <606966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606966/commits/0e26ac9d5d6cf7bd47e7d84beaef17bca5ab2910
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit 51257b97581bc9a8fd6ca4859724c6129d9e40f9)
---
 nixos/modules/services/hardware/monado.nix  | 2 +-
 nixos/modules/services/video/wivrn.nix      | 6 +++++-
 pkgs/by-name/mo/monado/package.nix          | 2 +-
 pkgs/by-name/op/opencomposite/package.nix   | 2 +-
 pkgs/by-name/op/openvr/package.nix          | 2 +-
 pkgs/by-name/op/openxr-loader/package.nix   | 1 +
 pkgs/by-name/pr/proton-rtsp-bin/package.nix | 3 +++
 pkgs/by-name/wa/wayvr/package.nix           | 2 +-
 pkgs/by-name/wi/wivrn/package.nix           | 1 +
 pkgs/by-name/xr/xrizer/package.nix          | 2 +-
 10 files changed, 16 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/hardware/monado.nix b/nixos/modules/services/hardware/monado.nix
index 488f0af850fb..c15d975496be 100644
--- a/nixos/modules/services/hardware/monado.nix
+++ b/nixos/modules/services/hardware/monado.nix
@@ -138,5 +138,5 @@ in
     };
   };
 
-  meta.maintainers = with lib.maintainers; [ Scrumplex ];
+  meta.teams = with lib.teams; [ xr ];
 }
diff --git a/nixos/modules/services/video/wivrn.nix b/nixos/modules/services/video/wivrn.nix
index e02af2015107..5a4dc533b944 100644
--- a/nixos/modules/services/video/wivrn.nix
+++ b/nixos/modules/services/video/wivrn.nix
@@ -25,6 +25,7 @@ let
     types
     maintainers
     makeBinPath
+    teams
     ;
   cfg = config.services.wivrn;
   configFormat = pkgs.formats.json { };
@@ -263,5 +264,8 @@ in
       pathsToLink = [ "/share/openxr" ];
     };
   };
-  meta.maintainers = with maintainers; [ passivelemon ];
+  meta = {
+    maintainers = with maintainers; [ passivelemon ];
+    teams = with teams; [ xr ];
+  };
 }
diff --git a/pkgs/by-name/mo/monado/package.nix b/pkgs/by-name/mo/monado/package.nix
index 4803acdee4d3..7adcd5e822da 100644
--- a/pkgs/by-name/mo/monado/package.nix
+++ b/pkgs/by-name/mo/monado/package.nix
@@ -175,7 +175,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Open source XR runtime";
     homepage = "https://monado.freedesktop.org/";
     license = lib.licenses.boost;
-    maintainers = with lib.maintainers; [ Scrumplex ];
+    teams = with lib.teams; [ xr ];
     platforms = lib.platforms.linux;
     mainProgram = "monado-cli";
   };
diff --git a/pkgs/by-name/op/opencomposite/package.nix b/pkgs/by-name/op/opencomposite/package.nix
index 70ad070f8ad6..887ee3c3a401 100644
--- a/pkgs/by-name/op/opencomposite/package.nix
+++ b/pkgs/by-name/op/opencomposite/package.nix
@@ -60,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Reimplementation of OpenVR, translating calls to OpenXR";
     homepage = "https://gitlab.com/znixian/OpenOVR";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ Scrumplex ];
+    teams = with lib.teams; [ xr ];
     # Upstream supports Windows and Linux only
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/op/openvr/package.nix b/pkgs/by-name/op/openvr/package.nix
index df8b576a164d..5c2722b93e7c 100644
--- a/pkgs/by-name/op/openvr/package.nix
+++ b/pkgs/by-name/op/openvr/package.nix
@@ -69,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "API and runtime that allows access to VR hardware from multiple vendors without requiring that applications have specific knowledge of the hardware they are targeting";
     homepage = "https://github.com/ValveSoftware/openvr";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ Scrumplex ];
+    teams = with lib.teams; [ xr ];
     platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/op/openxr-loader/package.nix b/pkgs/by-name/op/openxr-loader/package.nix
index bfb3811d19c1..8a32f476015b 100644
--- a/pkgs/by-name/op/openxr-loader/package.nix
+++ b/pkgs/by-name/op/openxr-loader/package.nix
@@ -75,5 +75,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     license = lib.licenses.asl20;
     maintainers = [ lib.maintainers.ralith ];
+    teams = with lib.teams; [ xr ];
   };
 })
diff --git a/pkgs/by-name/pr/proton-rtsp-bin/package.nix b/pkgs/by-name/pr/proton-rtsp-bin/package.nix
index 61d716ad8d09..1ca198662013 100644
--- a/pkgs/by-name/pr/proton-rtsp-bin/package.nix
+++ b/pkgs/by-name/pr/proton-rtsp-bin/package.nix
@@ -40,5 +40,8 @@ mkProtonBinDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       mistyttm
     ];
+    teams = with lib.teams; [
+      xr
+    ];
   };
 })
diff --git a/pkgs/by-name/wa/wayvr/package.nix b/pkgs/by-name/wa/wayvr/package.nix
index 891f80b37ff2..a8990159c0ff 100644
--- a/pkgs/by-name/wa/wayvr/package.nix
+++ b/pkgs/by-name/wa/wayvr/package.nix
@@ -151,10 +151,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
       mit # wayvr-ipc
     ];
     maintainers = with lib.maintainers; [
-      Scrumplex
       ImSapphire
       ShyAssassin
     ];
+    teams = with lib.teams; [ xr ];
     platforms = lib.platforms.linux;
     broken = stdenv.hostPlatform.isAarch64 && withOpenVR;
     mainProgram = "wayvr";
diff --git a/pkgs/by-name/wi/wivrn/package.nix b/pkgs/by-name/wi/wivrn/package.nix
index a1bd6f966a7c..c9c30d093888 100644
--- a/pkgs/by-name/wi/wivrn/package.nix
+++ b/pkgs/by-name/wi/wivrn/package.nix
@@ -213,6 +213,7 @@ stdenv.mkDerivation (finalAttrs: {
       ImSapphire
       passivelemon
     ];
+    teams = with lib.teams; [ xr ];
     platforms = lib.platforms.linux;
     mainProgram = "wivrn-server";
     sourceProvenance = [ lib.sourceTypes.fromSource ];
diff --git a/pkgs/by-name/xr/xrizer/package.nix b/pkgs/by-name/xr/xrizer/package.nix
index f047acba84ac..6ee030801db2 100644
--- a/pkgs/by-name/xr/xrizer/package.nix
+++ b/pkgs/by-name/xr/xrizer/package.nix
@@ -69,7 +69,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "XR-ize your favorite OpenVR games";
     homepage = "https://github.com/Supreeeme/xrizer";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ Scrumplex ];
+    teams = with lib.teams; [ xr ];
     platforms = builtins.attrNames platformPaths;
   };
 })
