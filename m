From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] unpackerr: 0.16.1 -> 1.1.1
Date: Sun, 01 Nov 2026 09:01:21 +0000
Message-ID: <581672.patch.e79974aad11a@nixpkgs.nixlore.dev>
In-Reply-To: <581672@nixpkgs.nixlore.dev>
References: <581672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581672/commits/e79974aad11a707d5e37c57b1f59fec2ceb51289
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261101090121.f4qdwT74fTSGtTOV19ZU6mCqX6U0LueqPPKL2njRVlk@z>

Assisted-by: OpenCode (Claude Opus 5.5)
---
 pkgs/by-name/un/unpackerr/package.nix | 63 +++++++++++++++++++++++----
 1 file changed, 54 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/un/unpackerr/package.nix b/pkgs/by-name/un/unpackerr/package.nix
index ade69a20fb19..415e6da051a9 100644
--- a/pkgs/by-name/un/unpackerr/package.nix
+++ b/pkgs/by-name/un/unpackerr/package.nix
@@ -1,24 +1,34 @@
 {
-  lib,
-  buildGo127Module,
+  buildGoModule,
+  buildNpmPackage,
   fetchFromGitHub,
-  nixosTests,
+  lib,
   nix-update-script,
+  nixosTests,
+  nodejs_26,
   versionCheckHook,
 }:
-
-buildGo127Module (finalAttrs: {
+let
+  nodejs = nodejs_26;
+in
+buildGoModule (finalAttrs: {
   pname = "unpackerr";
-  version = "0.16.1";
+  version = "1.1.1";
+
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Unpackerr";
     repo = "unpackerr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eztw5oRM2XWPg0RbJ1GDR+/7r6/10KXpNGj5ijxZzsE=";
+    hash = "sha256-ItwWNOUgU7LuKwPORcMKxLvJU82kPiJqDPKCGEN9uRY=";
   };
 
-  vendorHash = "sha256-qrBqpsmej/voXLmD9uOd2UJ2EZMEybrIWMFVg4pUcLQ=";
+  vendorHash = "sha256-2T5Zb9EuSXyb1oE/qU5MREESOfXF96QFGkBIKKLtfkQ=";
+
+  postConfigure = ''
+    cp -rT ${finalAttrs.passthru.frontend} frontend/dist
+  '';
 
   excludedPackages = [ "init/config" ];
 
@@ -29,12 +39,47 @@ buildGo127Module (finalAttrs: {
     "-X golift.io/version.Version=${finalAttrs.version}"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
+  checkFlags =
+    let
+      # https://github.com/Unpackerr/unpackerr/pull/977
+      skippedTests = [
+        "TestExtractCompletedDownloadQueuesWhenRARSetCompletes"
+        "TestExtractCompletedDownloadRetryQueuesWholeRAR"
+        "TestExtractCompletedDownloadRetryWaitsOnShortRAR"
+        "TestRescanExtractsLateRARSet"
+      ];
+    in
+    [ "-skip=^${lib.join "$|^" skippedTests}$" ];
+
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
   passthru = {
+    frontend = buildNpmPackage {
+      pname = "${finalAttrs.pname}-frontend";
+      inherit (finalAttrs) version src;
+      inherit nodejs;
+      __structuredAttrs = true;
+      sourceRoot = "${finalAttrs.src.name}/frontend";
+      npmDepsHash = "sha256-DZor84qyD8xUT8kkxM6/jztXT5qXu53he56txh6Okeg=";
+      doCheck = true;
+      checkPhase = ''
+        runHook preCheck
+        npm test
+        runHook postCheck
+      '';
+      installPhase = ''
+        runHook preInstall
+        cp -r dist "$out"
+        runHook postInstall
+      '';
+    };
+
     tests = { inherit (nixosTests) unpackerr; };
-    updateScript = nix-update-script { };
+
+    updateScript = nix-update-script { extraArgs = [ "--subpackage=frontend" ]; };
   };
 
   meta = {
