From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] vencord: switch to fetchPnpmCache
Date: Sun, 14 Jun 2026 13:38:28 +0000
Message-ID: <531657.patch.2a346229dc22@nixpkgs.nixlore.dev>
In-Reply-To: <531657@nixpkgs.nixlore.dev>
References: <531657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531657/commits/2a346229dc225b904826a3b4cefd3a3ccc451ae2
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/ve/vencord/package.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ve/vencord/package.nix b/pkgs/by-name/ve/vencord/package.nix
index 3c94f4d07253..582e3ea88492 100644
--- a/pkgs/by-name/ve/vencord/package.nix
+++ b/pkgs/by-name/ve/vencord/package.nix
@@ -7,8 +7,8 @@
   nix-update,
   nodejs,
   pnpm_12,
-  fetchPnpmDeps,
-  pnpmConfigHook,
+  fetchPnpmCache,
+  pnpmCacheConfigHook,
   stdenv,
   writeShellScript,
   discord,
@@ -31,20 +31,18 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-zvXwcq08Sjf0GoG+1/s+Pmn+hF41ZkP5wFjdFaCIa6w=";
   };
 
-  pnpmDeps = fetchPnpmDeps {
+  mitmCache = fetchPnpmCache {
     inherit (finalAttrs)
       pname
       src
       ;
-    inherit pnpm;
-    fetcherVersion = 5;
-    hash = "sha256-/cnY+wj2/oHohUwf7zUHsE4aWI8YdhBNO8jSVuvQH+M=";
+    hash = "sha256-6ZdkLzh1R8kccW0WQOE/FOHtn3yROaXKmxx4D2VUq+s=";
   };
 
   nativeBuildInputs = [
     git
     nodejs
-    pnpmConfigHook
+    pnpmCacheConfigHook
     pnpm
   ];
 
@@ -95,6 +93,10 @@ stdenv.mkDerivation (finalAttrs: {
     );
   };
 
+  __structuredAttrs = true;
+  strictDeps = true;
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Cutest Discord client mod";
     homepage = "https://github.com/Vendicated/Vencord";
