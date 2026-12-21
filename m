From: "Michael Fairley" <4374785+mfairley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] fleet: 4.96.1 -> 5.0.1
Date: Mon, 21 Dec 2026 00:56:45 +0000
Message-ID: <605289.patch.00b35ff45957@nixpkgs.nixlore.dev>
In-Reply-To: <605289@nixpkgs.nixlore.dev>
References: <605289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605289/commits/00b35ff45957f1ac7d87f43896c53ccfdf891e74
X-GitHub-Login: mfairley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221005645.bM-w0KM_vvkbGzVOuiphD4sVgvy6ljQ3M154Iz7pt5g@z>

Assisted-by: Antigravity (Gemini)
---
 pkgs/by-name/fl/fleet/package.nix | 23 +++++++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fl/fleet/package.nix b/pkgs/by-name/fl/fleet/package.nix
index 777e7012ced6..53c29b47c9e2 100644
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
-  version = "4.96.1";
+  version = "5.0.1";
   src = fetchFromGitHub {
     owner = "fleetdm";
     repo = "fleet";
     tag = "fleet-v${version}";
-    hash = "sha256-cwsxvan19BwG6IJ5ThcT4Zqm3JFldAadKCmhzYYI/Es=";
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
@@ -32,7 +36,7 @@ let
 
     yarnOfflineCache = fetchYarnDeps {
       yarnLock = src + "/yarn.lock";
-      hash = "sha256-yKTz9aGcrcgopyqF3QUMX9sdJHEWRx8UfMUoiDhGDJY=";
+      hash = "sha256-/lxXrSURua5+5Eb9QbDwG3B1DxNhxnaiXCoc1yVwzIU=";
     };
 
     NODE_ENV = "production";
@@ -58,7 +62,9 @@ in
 buildGoModule (finalAttrs: {
   inherit pname version src;
 
-  vendorHash = "sha256-FIPWgHmiqfeXhhMc4DsZed/ajQnhEuD1DMXe/88lG+I=";
+  __structuredAttrs = true;
+
+  vendorHash = "sha256-0/KCVxlG/tc1JtJWhzxIdj0WgE5GdX5QKR4POCk+WgM=";
 
   subPackages = [
     "cmd/fleet"
@@ -92,6 +98,14 @@ buildGoModule (finalAttrs: {
 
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
@@ -103,6 +117,7 @@ buildGoModule (finalAttrs: {
       asauzeau
       lesuisse
       bddvlpr
+      mfairley
     ];
     mainProgram = "fleet";
   };
