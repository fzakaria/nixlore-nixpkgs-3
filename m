From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] music-assistant-desktop: 0.8.2 -> 0.8.3
Date: Sat, 21 Nov 2026 12:31:51 +0000
Message-ID: <591265.patch.3e2cb3f3b1dd@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/3e2cb3f3b1ddeb7b5c8809d76e768ab0cb5e2deb
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121123151.4tCYlL5BB9eAw2Ye-eFVofepUvbgIGD7lngepqxzM5o@z>

---
 pkgs/by-name/mu/music-assistant-desktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mu/music-assistant-desktop/package.nix b/pkgs/by-name/mu/music-assistant-desktop/package.nix
index 76c804859d71..efe83ad15eb1 100644
--- a/pkgs/by-name/mu/music-assistant-desktop/package.nix
+++ b/pkgs/by-name/mu/music-assistant-desktop/package.nix
@@ -33,13 +33,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "music-assistant-desktop";
-  version = "0.8.2";
+  version = "0.8.3";
 
   src = fetchFromGitHub {
     owner = "music-assistant";
     repo = "desktop-app";
     tag = finalAttrs.version;
-    hash = "sha256-tFDQxmH3Gg7Tmwkj7nzf507r/woFGB7o78RX+mGYWis=";
+    hash = "sha256-ywweRmC8k/rulkVXZPu2i9O0QxLvapljSCqXgKxjBFg=";
   };
 
   patches = [
@@ -59,7 +59,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoRoot = "src-tauri";
   buildAndTestSubdir = finalAttrs.cargoRoot;
 
-  cargoHash = "sha256-2pLvJc8+Voikk8h03ybi6QGbC4NaKhzp/PTW4BSX+mQ=";
+  cargoHash = "sha256-f2CfX+AkzLFeY/ij4bA5r9CLnLbmtl9UqSeW5idWgLM=";
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = finalAttrs.src + "/yarn.lock";
