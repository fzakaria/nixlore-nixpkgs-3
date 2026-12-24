From: "Sachin Sankar" <mail.sachinsankar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pineconemc: 11.1.1 --> 12.0.0
Date: Thu, 24 Dec 2026 12:48:48 +0000
Message-ID: <606893.patch.43d6eab6397c@nixpkgs.nixlore.dev>
In-Reply-To: <606893@nixpkgs.nixlore.dev>
References: <606893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606893/commits/43d6eab6397c41416e7546382ff6803579f09832
X-GitHub-Login: sachin-sankar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224124848.zIIIMRw6S19b4AyZUiSN37NPsurfxlRVwI29S_sSw7U@z>

---
 pkgs/by-name/pi/pineconemc-unwrapped/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pineconemc-unwrapped/package.nix b/pkgs/by-name/pi/pineconemc-unwrapped/package.nix
index a6b8382a729b..c4c0f05305f4 100644
--- a/pkgs/by-name/pi/pineconemc-unwrapped/package.nix
+++ b/pkgs/by-name/pi/pineconemc-unwrapped/package.nix
@@ -21,7 +21,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pineconemc-unwrapped";
-  version = "11.1.1";
+  version = "12.0.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     tag = finalAttrs.version;
     # pulls libnbtplusplus (git submodule) at the exact commit the fork pins
     fetchSubmodules = true;
-    hash = "sha256-0zxviSzoCZkrUu9OZTGQe/+pwyGaklHDZYYeyAquVGw=";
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
