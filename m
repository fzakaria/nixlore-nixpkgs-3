From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] alps: 1.4.2 -> 1.5.5
Date: Sun, 27 Dec 2026 04:37:10 +0000
Message-ID: <607911.patch.488d508c3da3@nixpkgs.nixlore.dev>
In-Reply-To: <607911@nixpkgs.nixlore.dev>
References: <607911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607911/commits/488d508c3da37f0f428d1e865860bc1f5263ad01
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/al/alps/package.nix | 28 ++++++++++++++++++++++++----
 1 file changed, 24 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/al/alps/package.nix b/pkgs/by-name/al/alps/package.nix
index 8a7fc94b0a80..d75d0404a473 100644
--- a/pkgs/by-name/al/alps/package.nix
+++ b/pkgs/by-name/al/alps/package.nix
@@ -1,22 +1,25 @@
 {
   lib,
+  stdenv,
   buildGoModule,
   buildNpmPackage,
   fetchFromGitHub,
   nixosTests,
   util-linux,
   versionCheckHook,
+  nix-update-script,
 }:
 buildGoModule (finalAttrs: {
   pname = "alps";
-  version = "1.4.2";
+  version = "1.5.5";
   __structuredAttrs = true;
+  __darwinAllowLocalNetworking = true;
 
   src = fetchFromGitHub {
     owner = "migadu";
     repo = "alps";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LQlujdU6mJA7y5wqYKX2s8KTul/PPagCWmLtuT81HbM=";
+    hash = "sha256-5GsSy89+dpFdqhPPC739llVZoypliPCsYOkXk58wRrk=";
   };
 
   postPatch = ''
@@ -28,7 +31,7 @@ buildGoModule (finalAttrs: {
     cp -r ${finalAttrs.passthru.frontend} frontend/dist
   '';
 
-  vendorHash = "sha256-vsqTMmk9ErLHa0JoiowOtKDjoGMHV3OJnVEE5FQzaAI=";
+  vendorHash = "sha256-5YXbKhJ4JZXAdh4/RgRG+XO+iHHXQB2FWMYKZRiBlp4=";
 
   subPackages = [ "cmd/alps" ];
 
@@ -37,6 +40,22 @@ buildGoModule (finalAttrs: {
     "-X main.version=${finalAttrs.version}"
   ];
 
+  checkFlags =
+    let
+      skippedDarwinTests = [
+        # pledgePaths stats /etc, which fails with EPERM in the Darwin sandbox
+        "TestPledgeKeepsTheLogVisibleFromTheFirstUnveil"
+        "TestPledgeLogPathUsesRealNames"
+        "TestPledgeNeedsATempDirectoryBelowRoot"
+        "TestPledgeZoneSourcesAreReadOnly"
+        "TestPledgeOnlyReadsAssetsOfLoadedPlugins"
+        "TestPledgeChecksLinksEvenWhenAssetsAreMissing"
+      ];
+    in
+    lib.optionals stdenv.hostPlatform.isDarwin [
+      "-skip=^${lib.concatStringsSep "$|^" skippedDarwinTests}$"
+    ];
+
   postInstall = ''
     install -Dm644 -t "$out/lib/systemd/system/" dist/alps.service
   '';
@@ -51,7 +70,7 @@ buildGoModule (finalAttrs: {
       inherit (finalAttrs) version src;
       sourceRoot = "${finalAttrs'.src.name}/frontend";
 
-      npmDepsHash = "sha256-UybfjBDE0+QKwvLOclGuasSKN9ZOcpmMaCCoGfVw1dw=";
+      npmDepsHash = "sha256-7SoaHOqs1dh6Dd4OEH2XA2qPytfY8czFJX152EljW0I=";
 
       postPatch = ''
         rm -r dist
@@ -67,6 +86,7 @@ buildGoModule (finalAttrs: {
       '';
     });
     tests = { inherit (nixosTests) alps; };
+    updateScript = nix-update-script { extraArgs = [ "--subpackage=frontend" ]; };
   };
 
   meta = {
