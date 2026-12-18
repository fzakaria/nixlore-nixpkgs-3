From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-lc: fix static cross compilation
Date: Fri, 18 Dec 2026 21:13:08 +0000
Message-ID: <604408.patch.f4843ed6677c@nixpkgs.nixlore.dev>
In-Reply-To: <604408@nixpkgs.nixlore.dev>
References: <604408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604408/commits/f4843ed6677c642582e240857318956673c6bf6e
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/aw/aws-lc/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/aw/aws-lc/package.nix b/pkgs/by-name/aw/aws-lc/package.nix
index eb03df10b0e5..a835f6fab102 100644
--- a/pkgs/by-name/aw/aws-lc/package.nix
+++ b/pkgs/by-name/aw/aws-lc/package.nix
@@ -115,7 +115,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = enableTests;
   checkTarget = "run_tests";
-  preCheck = "export AWS_LC_NUM_TEST_WORKERS=$NIX_BUILD_CORES";
+  preCheck = ''
+    export AWS_LC_NUM_TEST_WORKERS=$NIX_BUILD_CORES
+  ''
+  # The static SSL test runner needs the system linker to resolve libc symbols.
+  +
+    lib.optionalString
+      (stdenv.hostPlatform.isStatic && stdenv.buildPlatform.canExecute stdenv.hostPlatform)
+      ''
+        export GOFLAGS="-ldflags=-linkmode=external"
+      '';
 
   postInstall = ''
     moveToOutput lib/crypto/cmake "$dev"
@@ -129,8 +138,6 @@ stdenv.mkDerivation (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "version";
 
-  env.GOFLAGS = lib.optionalString stdenv.hostPlatform.isStatic "-ldflags=-linkmode=external";
-
   __darwinAllowLocalNetworking = true;
   __structuredAttrs = true;
 
@@ -141,6 +148,7 @@ stdenv.mkDerivation (finalAttrs: {
       firecracker-static = pkgsStatic.firecracker;
       static = pkgsStatic.aws-lc;
       cross = pkgsCross.aarch64-multiplatform.aws-lc;
+      cross-static = pkgsCross.aarch64-multiplatform.pkgsStatic.aws-lc;
     };
     updateScript = nix-update-script { };
   };
