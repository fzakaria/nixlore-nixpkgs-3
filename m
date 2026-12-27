From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefly-iii: 6.7.21 -> 6.7.24
Date: Sun, 27 Dec 2026 15:37:26 +0000
Message-ID: <608102.patch.205b541420e2@nixpkgs.nixlore.dev>
In-Reply-To: <608102@nixpkgs.nixlore.dev>
References: <608102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608102/commits/205b541420e26eb6ef011eeb1187c71926c7584a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2afd398f6490edac9a9c21384bedbce27becea54)
---
 pkgs/by-name/fi/firefly-iii/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/fi/firefly-iii/package.nix b/pkgs/by-name/fi/firefly-iii/package.nix
index a614f4f18158..ed5de648d150 100644
--- a/pkgs/by-name/fi/firefly-iii/package.nix
+++ b/pkgs/by-name/fi/firefly-iii/package.nix
@@ -13,7 +13,7 @@
 }:
 let
   php = php86;
-  version = "6.7.21";
+  version = "6.7.24";
 
   # Release tarball contains translations downloaded from crowdin
   releaseTarball = fetchzip {
@@ -21,7 +21,7 @@ let
     inherit version;
     url = "https://github.com/firefly-iii/firefly-iii/releases/download/v${version}/FireflyIII-v${version}.tar.gz";
     stripRoot = false;
-    hash = "sha256-dao9nbrUqvsqY9ErHmHDJ4/RWSsgu65IoBsNqYMbGuA=";
+    hash = "sha256-9dPnNG+KCkvbNcEvWpDoQ1dRUR5iMvsJR8Q7x4xNDlg=";
   };
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -33,7 +33,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     owner = "firefly-iii";
     repo = "firefly-iii";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IpVcHL+c2a2dog6O5OMIHHBnhDjHW1rnibOGZAPXkME=";
+    hash = "sha256-IuKtNhTjyUVbxtVG6GipOYYYifwUfX3JE//RooN6tgU=";
   };
 
   buildInputs = [ php ];
@@ -51,13 +51,13 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname src version;
     composerStrictValidation = true;
     strictDeps = true;
-    vendorHash = "sha256-oZIvYuwWPCIalpmm96mKMNpTdpzh/KmQ8vQ/rwn771k=";
+    vendorHash = "sha256-mcNTfV6jszXK/Kq+pitkbS6D/hTkwaWhGpVPswUyLs8=";
   };
 
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) src;
     name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
-    hash = "sha256-9luIwkkmMdFoEdBjL+lRot/dqBPGFlMcXx1lLqB8n6k=";
+    hash = "sha256-UWiBVio5FRbBmLAW5xC6nnDEx31nn90pDNtqtN9snQ4=";
   };
 
   preInstall = ''
