From: "Michael Fairley" <4374785+mfairley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fleet: 4.92.1 -> 5.0.1
Date: Mon, 21 Dec 2026 00:56:45 +0000
Message-ID: <605289.patch.540f1cf3c514@nixpkgs.nixlore.dev>
In-Reply-To: <605289@nixpkgs.nixlore.dev>
References: <605289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605289/commits/540f1cf3c5148f219d8fe3bab33e76527e312aa0
X-GitHub-Login: mfairley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221005645.kB18Joru2J0C41oDhc81FTHTvi0L1cyJsAZLc0HpQTU@z>

Assisted-by: Antigravity (Gemini)
---
 pkgs/by-name/fl/fleet/package.nix | 27 +++++++++++++++++++++++----
 1 file changed, 23 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fl/fleet/package.nix b/pkgs/by-name/fl/fleet/package.nix
index 3e94178e94c8..53c29b47c9e2 100644
--- a/pkgs/by-name/fl/fleet/package.nix
+++ b/pkgs/by-name/fl/fleet/package.nix
@@ -9,21 +9,25 @@
   buildGoModule,
   go-bindata,
   versionCheckHook,
+  nix-update-script,
 }:
 let
   pname = "fleet";
-  version = "4.92.1";
+  version = "5.0.1";
   src = fetchFromGitHub {
     owner = "fleetdm";
     repo = "fleet";
     tag = "fleet-v${version}";
-    hash = "sha256-O6BXxILefLY8zAUGsiAGixcD35+mpm/631s6711A5RE=";
+    hash = "sha256-E9QABFRVEjMME14ih7Hr4eBNL4rvsZulfe3aROnTYzc=";
   };
 
   frontend = stdenvNoCC.mkDerivation {
     pname = "${pname}-frontend";
     inherit version src;
 
+    __structuredAttrs = true;
+    strictDeps = true;
+
     nativeBuildInputs = [
       yarnConfigHook
       yarnBuildHook
@@ -32,12 +36,16 @@ let
 
     yarnOfflineCache = fetchYarnDeps {
       yarnLock = src + "/yarn.lock";
-      hash = "sha256-ZhkCkaX6mzavOAfSyK81s6wVN59VvBkRVBfgIfw17vE=";
+      hash = "sha256-/lxXrSURua5+5Eb9QbDwG3B1DxNhxnaiXCoc1yVwzIU=";
     };
 
     NODE_ENV = "production";
     yarnBuildScript = "webpack";
 
+    preBuild = ''
+      yarn generate:osquery-sql-parser
+    '';
+
     installPhase = ''
       runHook preInstall
 
@@ -54,7 +62,9 @@ in
 buildGoModule (finalAttrs: {
   inherit pname version src;
 
-  vendorHash = "sha256-PdJ6oCLC5CNLAXCS5KSrCTxUNcSxYLrx4myZ1e1TR58=";
+  __structuredAttrs = true;
+
+  vendorHash = "sha256-0/KCVxlG/tc1JtJWhzxIdj0WgE5GdX5QKR4POCk+WgM=";
 
   subPackages = [
     "cmd/fleet"
@@ -88,6 +98,14 @@ buildGoModule (finalAttrs: {
 
   passthru = {
     inherit frontend;
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "^fleet-v(\\d+\\.\\d+\\.\\d+)$"
+        "--subpackage"
+        "frontend"
+      ];
+    };
   };
 
   meta = {
@@ -99,6 +117,7 @@ buildGoModule (finalAttrs: {
       asauzeau
       lesuisse
       bddvlpr
+      mfairley
     ];
     mainProgram = "fleet";
   };
