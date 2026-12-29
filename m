From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] omp: 19.8.15 -> 19.8.16
Date: Tue, 29 Dec 2026 18:39:31 +0000
Message-ID: <609054.patch.2554a771cffd@nixpkgs.nixlore.dev>
In-Reply-To: <609054@nixpkgs.nixlore.dev>
References: <609054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609054/commits/2554a771cffd87a850b44c73aff5fc2bd222a0c1
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229183931.R_HG82oepcE9a38qOeC4YsAQx69ZiMko4eHMGnBbCWk@z>

Diff: https://github.com/can1357/oh-my-pi/compare/v19.8.15...v19.8.16

Changelog: https://github.com/can1357/oh-my-pi/releases/tag/v19.8.16
---
 pkgs/by-name/om/omp/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/om/omp/package.nix b/pkgs/by-name/om/omp/package.nix
index 82f612497c3d..b81a5a60ce2c 100644
--- a/pkgs/by-name/om/omp/package.nix
+++ b/pkgs/by-name/om/omp/package.nix
@@ -33,7 +33,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "omp";
-  version = "19.8.15";
+  version = "19.8.16";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -42,12 +42,12 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "can1357";
     repo = "oh-my-pi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/ZYEo7MfyZWkIxs8O+4v5/1Hx66ftD5uPKZax1wdog0=";
+    hash = "sha256-sQJl8IEZ7Bs/rUotMwd0juk+rBV9uFafU0F7BxH84Rg=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src;
-    hash = "sha256-w4nG8CdDwf63h2UjdabCCKd5/RehqrPFgeqQJx1RIQo=";
+    hash = "sha256-XNJU8Gl4IB86I9g+QLzxKQmlfz75rkCe6EGebHOfSnU=";
   };
 
   postPatch = ''
@@ -115,7 +115,7 @@ stdenv.mkDerivation (finalAttrs: {
     # Prevents breaking symlinks in node_modules
     dontFixup = true;
 
-    outputHash = "sha256-lFj16+CiVLHtqRrN8bOdgkJTuRVL7y2DlqSIyuNPYbA=";
+    outputHash = "sha256-vXWsWv1jxshzwQTfaBVHVC2ex9PMtfdWGisI68rpcv4=";
     outputHashMode = "recursive";
   };
 
