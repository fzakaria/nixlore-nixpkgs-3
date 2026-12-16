From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] novalist: only add ROCm libraries to the backend FHS env with rocmSupport
Date: Wed, 16 Dec 2026 09:59:04 +0000
Message-ID: <603128.patch.bddce476b389@nixpkgs.nixlore.dev>
In-Reply-To: <603128@nixpkgs.nixlore.dev>
References: <603128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603128/commits/bddce476b389a212d3a649c80f343b72ef874554
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/no/novalist/package.nix | 34 ++++++++++++++++------------
 1 file changed, 19 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/no/novalist/package.nix b/pkgs/by-name/no/novalist/package.nix
index a7befa7e11a1..dc83f04d5730 100644
--- a/pkgs/by-name/no/novalist/package.nix
+++ b/pkgs/by-name/no/novalist/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  config,
   buildNpmPackage,
   buildDotnetModule,
   buildFHSEnv,
@@ -128,21 +129,24 @@ buildNpmPackage (finalAttrs: {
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
+      ++ lib.optionals config.rocmSupport (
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
