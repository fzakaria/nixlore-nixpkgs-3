From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] noctalia: 5.7.0 -> 5.8.0
Date: Mon, 14 Dec 2026 16:49:57 +0000
Message-ID: <602393.patch.730e00b016b5@nixpkgs.nixlore.dev>
In-Reply-To: <602393@nixpkgs.nixlore.dev>
References: <602393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602393/commits/730e00b016b50526bac86cdd6a7eb68dda785d3d
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://noctalia.dev/changelogs/v5.8.0
---
 pkgs/by-name/no/noctalia/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/no/noctalia/package.nix b/pkgs/by-name/no/noctalia/package.nix
index 6c0d1c953f57..82736de8a19e 100644
--- a/pkgs/by-name/no/noctalia/package.nix
+++ b/pkgs/by-name/no/noctalia/package.nix
@@ -13,6 +13,7 @@
   autoAddDriverRunpath,
   installShellFiles,
   versionCheckHook,
+  writableTmpDirAsHomeHook,
 
   # libraries
   cairo,
@@ -58,13 +59,13 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "noctalia";
-  version = "5.7.0";
+  version = "5.8.0";
 
   src = fetchFromGitHub {
     owner = "noctalia-dev";
     repo = "noctalia";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cYii5OGvs1KscSM72T1zr0BuTxSM6OyaRiGtIzCTwxs=";
+    hash = "sha256-1Osaq+yF35yA671/SF37JNG2DXWeAKyj2Gpc/7yesyc=";
   };
 
   strictDeps = true;
@@ -77,6 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
     makeBinaryWrapper
     autoAddDriverRunpath
     installShellFiles
+    writableTmpDirAsHomeHook
   ];
 
   buildInputs = [
@@ -137,15 +139,13 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
-  # Broken in 5.7.0
-  disabledTests = [ "noctalia:plugin_file_cache" ];
 
   nativeCheckInputs = [
     tzdata
     gitMinimal
   ];
 
-  doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+  doInstallCheck = true;
 
   nativeInstallCheckInputs = [
     versionCheckHook
