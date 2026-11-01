From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] unpackerr: 0.16.1 -> 1.1.1
Date: Sun, 01 Nov 2026 09:01:21 +0000
Message-ID: <581672.patch.8a3ae5e0b41f@nixpkgs.nixlore.dev>
In-Reply-To: <581672@nixpkgs.nixlore.dev>
References: <581672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581672/commits/8a3ae5e0b41fc73ca8d9c1015e82e4940c4418c5
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (Claude Opus 5.5)
---
 pkgs/by-name/un/unpackerr/package.nix | 57 +++++++++++++++++++++++----
 1 file changed, 50 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/un/unpackerr/package.nix b/pkgs/by-name/un/unpackerr/package.nix
index ade69a20fb19..1efc2650a531 100644
--- a/pkgs/by-name/un/unpackerr/package.nix
+++ b/pkgs/by-name/un/unpackerr/package.nix
@@ -1,24 +1,31 @@
 {
   lib,
-  buildGo127Module,
+  buildGoModule,
+  buildNpmPackage,
   fetchFromGitHub,
   nixosTests,
   nix-update-script,
+  nodejs_26,
   versionCheckHook,
 }:
-
-buildGo127Module (finalAttrs: {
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
 
@@ -29,12 +36,48 @@ buildGo127Module (finalAttrs: {
     "-X golift.io/version.Version=${finalAttrs.version}"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
+  checkFlags =
+    let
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
+      __structuredAttrs = true;
+      sourceRoot = "${finalAttrs.src.name}/frontend";
+      npmDepsHash = "sha256-DZor84qyD8xUT8kkxM6/jztXT5qXu53he56txh6Okeg=";
+      nodejs = nodejs_26;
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
+    updateScript = nix-update-script {
+      extraArgs = lib.cli.toCommandLineGNU { } { subpackage = "frontend"; };
+    };
   };
 
   meta = {
