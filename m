From: "Sachin Sankar" <mail.sachinsankar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pineconemc: 11.1.2 -> 12.0.0
Date: Thu, 31 Dec 2026 17:16:19 +0000
Message-ID: <609903.patch.12841173b061@nixpkgs.nixlore.dev>
In-Reply-To: <609903@nixpkgs.nixlore.dev>
References: <609903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609903/commits/12841173b06144eb0fdee8f8a6aa6a09d7cfb72f
X-GitHub-Login: sachin-sankar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pineconemc-unwrapped/package.nix | 11 +++++++++--
 pkgs/by-name/pi/pineconemc/package.nix           |  1 +
 2 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pineconemc-unwrapped/package.nix b/pkgs/by-name/pi/pineconemc-unwrapped/package.nix
index 3ceba3ba94fb..c4c0f05305f4 100644
--- a/pkgs/by-name/pi/pineconemc-unwrapped/package.nix
+++ b/pkgs/by-name/pi/pineconemc-unwrapped/package.nix
@@ -21,7 +21,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pineconemc-unwrapped";
-  version = "11.1.2";
+  version = "12.0.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     tag = finalAttrs.version;
     # pulls libnbtplusplus (git submodule) at the exact commit the fork pins
     fetchSubmodules = true;
-    hash = "sha256-+zat+ecVSlrdDRmlUvU+6RaAsgXCLdtSMsc2oXat2ic=";
+    hash = "sha256-31DBWVgBSN5MAiHeTgtSf+Cg5EFUCOHIgTEWbp8gBiU=";
   };
 
   # Ensure that instance shortcuts point to our final wrapper, rather than this unwrapped version
@@ -103,5 +103,12 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "elyprismlauncher";
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     maintainers = with lib.maintainers; [ sachin-sankar ];
+    problems.removal = {
+      message = "PineconeMC is discontinued upstream and 12.0.0 is its last release. Upstream recommends switching to Freesm Launcher, which supports Ely.by accounts and skins and migrates PineconeMC data automatically.";
+      urls = [
+        "https://github.com/ElyPrismLauncher/Launcher/releases/tag/12.0.0"
+        "https://freesmlauncher.org"
+      ];
+    };
   };
 })
diff --git a/pkgs/by-name/pi/pineconemc/package.nix b/pkgs/by-name/pi/pineconemc/package.nix
index a19f30c7b74d..57e9b36e33c1 100644
--- a/pkgs/by-name/pi/pineconemc/package.nix
+++ b/pkgs/by-name/pi/pineconemc/package.nix
@@ -160,6 +160,7 @@ symlinkJoin {
       maintainers
       mainProgram
       platforms
+      problems
       ;
   };
 }
