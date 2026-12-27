From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] aws-lc: fix static cross compilation
Date: Sun, 27 Dec 2026 00:46:09 +0000
Message-ID: <607833.patch.34b212e09c86@nixpkgs.nixlore.dev>
In-Reply-To: <607833@nixpkgs.nixlore.dev>
References: <607833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607833/commits/34b212e09c863e452155ff4b88f5e4e0d67356ad
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/aw/aws-lc/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/aw/aws-lc/package.nix b/pkgs/by-name/aw/aws-lc/package.nix
index eb03df10b0e5..e323a0e76951 100644
--- a/pkgs/by-name/aw/aws-lc/package.nix
+++ b/pkgs/by-name/aw/aws-lc/package.nix
@@ -115,7 +115,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = enableTests;
   checkTarget = "run_tests";
-  preCheck = "export AWS_LC_NUM_TEST_WORKERS=$NIX_BUILD_CORES";
+  preCheck = ''
+    export AWS_LC_NUM_TEST_WORKERS=$NIX_BUILD_CORES
+  ''
+  # The static SSL test runner needs the system linker to resolve libc symbols.
+  + lib.optionalString stdenv.hostPlatform.isStatic ''
+    export GOFLAGS="-ldflags=-linkmode=external"
+  '';
 
   postInstall = ''
     moveToOutput lib/crypto/cmake "$dev"
@@ -129,8 +135,6 @@ stdenv.mkDerivation (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "version";
 
-  env.GOFLAGS = lib.optionalString stdenv.hostPlatform.isStatic "-ldflags=-linkmode=external";
-
   __darwinAllowLocalNetworking = true;
   __structuredAttrs = true;
 
@@ -141,6 +145,7 @@ stdenv.mkDerivation (finalAttrs: {
       firecracker-static = pkgsStatic.firecracker;
       static = pkgsStatic.aws-lc;
       cross = pkgsCross.aarch64-multiplatform.aws-lc;
+      cross-static = pkgsCross.aarch64-multiplatform.pkgsStatic.aws-lc;
     };
     updateScript = nix-update-script { };
   };
