From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-lc: fix static cross compilation
Date: Tue, 22 Dec 2026 04:28:50 +0000
Message-ID: <605849.patch.4dfa918eaf37@nixpkgs.nixlore.dev>
In-Reply-To: <605849@nixpkgs.nixlore.dev>
References: <605849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605849/commits/4dfa918eaf373ff88950ff7bd71735d0ff2bc945
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
(cherry picked from commit 34b212e09c863e452155ff4b88f5e4e0d67356ad)
---
 pkgs/by-name/aw/aws-lc/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/aw/aws-lc/package.nix b/pkgs/by-name/aw/aws-lc/package.nix
index b4177e4dc732..e829eb6dea90 100644
--- a/pkgs/by-name/aw/aws-lc/package.nix
+++ b/pkgs/by-name/aw/aws-lc/package.nix
@@ -116,7 +116,13 @@ stdenv.mkDerivation (finalAttrs: {
 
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
@@ -130,8 +136,6 @@ stdenv.mkDerivation (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "version";
 
-  env.GOFLAGS = lib.optionalString stdenv.hostPlatform.isStatic "-ldflags=-linkmode=external";
-
   __darwinAllowLocalNetworking = true;
   __structuredAttrs = true;
 
@@ -142,6 +146,7 @@ stdenv.mkDerivation (finalAttrs: {
       firecracker-static = pkgsStatic.firecracker;
       static = pkgsStatic.aws-lc;
       cross = pkgsCross.aarch64-multiplatform.aws-lc;
+      cross-static = pkgsCross.aarch64-multiplatform.pkgsStatic.aws-lc;
     };
     updateScript = nix-update-script { };
   };
