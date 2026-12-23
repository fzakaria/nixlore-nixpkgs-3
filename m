From: "Gene Liverman" <gene@technicalissues.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] immich-kiosk: 0.44.2 -> 0.48.1
Date: Wed, 23 Dec 2026 23:22:44 +0000
Message-ID: <606694.patch.7df096c6f6e1@nixpkgs.nixlore.dev>
In-Reply-To: <606694@nixpkgs.nixlore.dev>
References: <606694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606694/commits/7df096c6f6e186e1985cffd21056784bd655b7ab
X-GitHub-Login: genebean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223232244.tGgx-xoUuX8WGVtNOZE91gHLTosh4UIEZJxUuSpIPU0@z>

Changelog: https://github.com/damongolding/immich-kiosk/compare/v0.44.2...v0.48.1
Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/im/immich-kiosk/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/im/immich-kiosk/package.nix b/pkgs/by-name/im/immich-kiosk/package.nix
index 44969653458c..b6f7199d616d 100644
--- a/pkgs/by-name/im/immich-kiosk/package.nix
+++ b/pkgs/by-name/im/immich-kiosk/package.nix
@@ -10,13 +10,13 @@
 
 buildGo127Module rec {
   pname = "immich-kiosk";
-  version = "0.44.2";
+  version = "0.48.1";
 
   src = fetchFromGitHub {
     owner = "damongolding";
     repo = "immich-kiosk";
     tag = "v${version}";
-    hash = "sha256-E1emLQzXPRdhsQeoOjyVBZODXiSFbxVII2CWsdtrEw0=";
+    hash = "sha256-0xaXD2R7aG27bR/iSwVCZNh6czAx0I+4NMEaSqKyHr8=";
   };
 
   postPatch = ''
@@ -25,13 +25,13 @@ buildGo127Module rec {
     # immich-kiosk bumps go at a faster cadence than nixpkgs
     sed -i -E 's/^go 1\.27\.[0-9]+$/go 1.27/' go.mod
   '';
-  vendorHash = "sha256-2N5tk4xEW45cBQbdrGAdFJ9ovLBSCP1wx9z9R5OGQVQ=";
+  vendorHash = "sha256-BvPHB5qcwIsG/i4UIpgzchxk59rRU8sJNIv/EGlpRas=";
   proxyVendor = true;
 
   npmDeps = fetchNpmDeps {
     inherit src;
     sourceRoot = "${src.name}/frontend";
-    hash = "sha256-eKKguY1nlStG86Iap4aSz2hi0LgXkInp8YDGyypYmlI=";
+    hash = "sha256-nCb0nkTxQbD2ciwEvHHH0eWole8tkOO9825f++oHUoU=";
   };
   # Frontend is in a subdirectory
   npmRoot = "frontend";
