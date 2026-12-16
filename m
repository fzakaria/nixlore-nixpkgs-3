From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] novalist: add rocmSupport option for the backend FHS env
Date: Wed, 16 Dec 2026 09:59:04 +0000
Message-ID: <603128.patch.44a64e26f16f@nixpkgs.nixlore.dev>
In-Reply-To: <603128@nixpkgs.nixlore.dev>
References: <603128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603128/commits/44a64e26f16ff4e6f7b2e347b59b390c685fa468
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/no/novalist/package.nix | 37 +++++++++++++++++-----------
 1 file changed, 22 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/no/novalist/package.nix b/pkgs/by-name/no/novalist/package.nix
index a7befa7e11a1..8bd7f1649f41 100644
--- a/pkgs/by-name/no/novalist/package.nix
+++ b/pkgs/by-name/no/novalist/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  config,
   buildNpmPackage,
   buildDotnetModule,
   buildFHSEnv,
@@ -10,6 +11,9 @@
   makeDesktopItem,
   makeWrapper,
   nodejs_24,
+
+  # Expose the ROCm libraries that the ROCm torch wheels of the AI/Speech extensions expect
+  rocmSupport ? config.rocmSupport,
 }:
 
 let
@@ -128,21 +132,24 @@ buildNpmPackage (finalAttrs: {
         pkgs.zlib
       ]
       # AMD's ROCm torch wheels expect these on the system instead of bundling them.
-      ++ (with pkgs.rocmPackages; [
-        clr
-        hipblas
-        hipblaslt
-        hipfft
-        hiprand
-        hipsolver
-        hipsparse
-        hipsparselt
-        miopen
-        rccl
-        rocblas
-        rocsolver
-        roctracer
-      ]);
+      ++ lib.optionals rocmSupport (
+        with pkgs.rocmPackages;
+        [
+          clr
+          hipblas
+          hipblaslt
+          hipfft
+          hiprand
+          hipsolver
+          hipsparse
+          hipsparselt
+          miopen
+          rccl
+          rocblas
+          rocsolver
+          roctracer
+        ]
+      );
     runScript = lib.getExe finalAttrs.passthru.backend;
     meta.mainProgram = "novalist-backend";
   };
