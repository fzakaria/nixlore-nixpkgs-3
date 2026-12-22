From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] omp: 19.8.6 -> 19.8.10
Date: Tue, 22 Dec 2026 20:03:03 +0000
Message-ID: <606099.patch.eb9826e50be8@nixpkgs.nixlore.dev>
In-Reply-To: <606099@nixpkgs.nixlore.dev>
References: <606099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606099/commits/eb9826e50be86d393e0aa2d920be8883306041db
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/can1357/oh-my-pi/compare/v19.8.6...v19.8.10

Changelog: https://github.com/can1357/oh-my-pi/releases/tag/v19.8.10
---
 pkgs/by-name/om/omp/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/om/omp/package.nix b/pkgs/by-name/om/omp/package.nix
index 939364cdf720..6a7825594ca3 100644
--- a/pkgs/by-name/om/omp/package.nix
+++ b/pkgs/by-name/om/omp/package.nix
@@ -31,7 +31,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "omp";
-  version = "19.8.6";
+  version = "19.8.10";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -40,12 +40,12 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "can1357";
     repo = "oh-my-pi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LSFSjjCAGFvbE5GFoGZnyAzxrn87Fl44VJLsbjfKHLM=";
+    hash = "sha256-XDNvDAqLWq0GbUaLeHQcJeUFfpng8BOBqJQmtWnZ7SU=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src;
-    hash = "sha256-+h0Kxf6rr6qLgeBiv0xnCbLrn8JiMFZMRZ6BHUjlk+I=";
+    hash = "sha256-2+d6GObtVepl4zLd3fRQSerAZlTCjH90f8L+vvXL/bM=";
   };
 
   postPatch = ''
@@ -113,7 +113,7 @@ stdenv.mkDerivation (finalAttrs: {
     # Prevents breaking symlinks in node_modules
     dontFixup = true;
 
-    outputHash = "sha256-aPUsOs+XL4T9HQLUL+XSbh1oh0l7/8YyCCYvZZdS1CU=";
+    outputHash = "sha256-lFj16+CiVLHtqRrN8bOdgkJTuRVL7y2DlqSIyuNPYbA=";
     outputHashMode = "recursive";
   };
 
@@ -192,7 +192,7 @@ stdenv.mkDerivation (finalAttrs: {
     runHook preInstall
 
     mkdir -p $out/lib/omp
-    cp -R packages python node_modules $out/lib/omp/
+    cp -R packages node_modules $out/lib/omp/
     chmod -R u+w $out/lib/omp
 
     # Prune foreign binaries to eliminate dead code and prevent autoPatchelf issues
