From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] age-plugin-tpm: 1.0.1 -> 1.1.0
Date: Thu, 24 Dec 2026 09:41:48 +0000
Message-ID: <606832.patch.3b356d7a626b@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/3b356d7a626b588b14c39269f9cdc4fc8d9e2a0a
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094148.5TeEIo_QRaZqJsXIU3lQRNNfA8553qVhyPMQL0H4Ko0@z>

Changelog: https://github.com/Foxboron/age-plugin-tpm/releases/tag/v1.1.0
Diff: https://github.com/Foxboron/age-plugin-tpm/compare/v1.0.1...v1.1.0
(cherry picked from commit 9410ef2d4c4b136fffa181592b2959c622f06f97)
---
 pkgs/by-name/ag/age-plugin-tpm/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ag/age-plugin-tpm/package.nix b/pkgs/by-name/ag/age-plugin-tpm/package.nix
index f354e695d26f..c6147d00dd1c 100644
--- a/pkgs/by-name/ag/age-plugin-tpm/package.nix
+++ b/pkgs/by-name/ag/age-plugin-tpm/package.nix
@@ -12,18 +12,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "age-plugin-tpm";
-  version = "1.0.1";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "Foxboron";
     repo = "age-plugin-tpm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1BHVQY8ZexwdjchQiG8aQMEPukq/3ez+QYY1X67DgPc=";
+    hash = "sha256-3z0B9OPdu+/MNoTimNwi1CX5p95iQMY7RjC6fTn+X4U=";
   };
 
   proxyVendor = true;
 
-  vendorHash = "sha256-CbgDGyVQ9MTYCe56M1VzMnap5P6Y9p4jnK8tyr3zh20=";
+  vendorHash = "sha256-re50EXPfP9pTR8w/4XJ58wWtzMuVBtjf3sHxyt8+UTM=";
 
   nativeCheckInputs = [
     age
@@ -57,6 +57,5 @@ buildGoModule (finalAttrs: {
     maintainers = with lib.maintainers; [
       sgo
     ];
-    broken = lib.versionAtLeast age.version "1.4"; # https://github.com/Foxboron/age-plugin-tpm/issues/51
   };
 })
