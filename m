From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] vesktop: switch to fetchPnpmCache
Date: Sun, 14 Jun 2026 13:38:29 +0000
Message-ID: <531657.patch.be938ae35ade@nixpkgs.nixlore.dev>
In-Reply-To: <531657@nixpkgs.nixlore.dev>
References: <531657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531657/commits/be938ae35adeab02adb6470fb3575c5492178030
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/ve/vesktop/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
index 03e7a8e25a83..d92859b0a790 100644
--- a/pkgs/by-name/ve/vesktop/package.nix
+++ b/pkgs/by-name/ve/vesktop/package.nix
@@ -18,8 +18,8 @@
   libxtst,
   autoPatchelfHook,
   pnpm_12,
-  fetchPnpmDeps,
-  pnpmConfigHook,
+  fetchPnpmCache,
+  pnpmCacheConfigHook,
   nodejs,
   jq,
   nix-update-script,
@@ -43,21 +43,18 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-BvUcoCNUj+O5Qs3V2V4hvZJI6RwcxfmwmPFNYNQXX4U=";
   };
 
-  pnpmDeps = fetchPnpmDeps {
+  mitmCache = fetchPnpmCache {
     inherit (finalAttrs)
       pname
-      version
       src
       patches
       ;
-    pnpm = pnpm_12;
-    fetcherVersion = 5;
-    hash = "sha256-sPc/crZsQM2CNmCiwnxWKLDNMk/Vnsaao97NrUnwdow=";
+    hash = "sha256-i9g8yttLqNBBbPgsLhbLcGeWMG1R/eygkU9SB8GjhmM=";
   };
 
   nativeBuildInputs = [
     nodejs
-    pnpmConfigHook
+    pnpmCacheConfigHook
     pnpm_12
     jq
   ]
@@ -190,10 +187,13 @@ stdenv.mkDerivation (finalAttrs: {
   });
 
   passthru = {
-    inherit (finalAttrs) pnpmDeps;
     updateScript = nix-update-script { };
   };
 
+  __structuredAttrs = true;
+  strictDeps = true;
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Alternative Discord client with Vencord built-in";
     homepage = "https://github.com/Vencord/Vesktop";
