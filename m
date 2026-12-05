From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/28] sequoia-sqv: use OpenSSL crypto backend
Date: Sat, 05 Dec 2026 22:12:35 +0000
Message-ID: <598119.patch.2855c8f1126b@nixpkgs.nixlore.dev>
In-Reply-To: <598119@nixpkgs.nixlore.dev>
References: <598119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598119/commits/2855c8f1126bc58a9a200e9136bf7421c1436d2b
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/se/sequoia-sqv/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/sequoia-sqv/package.nix b/pkgs/by-name/se/sequoia-sqv/package.nix
index 962ccbbc1811..6d38fe90c2b7 100644
--- a/pkgs/by-name/se/sequoia-sqv/package.nix
+++ b/pkgs/by-name/se/sequoia-sqv/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   fetchFromGitLab,
-  nettle_3,
+  openssl,
   nix-update-script,
   rustPlatform,
   pkg-config,
@@ -28,9 +28,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
-    nettle_3
+    openssl
   ];
 
+  # Disable Nettle in favor of OpenSSL's PQC support
+  buildNoDefaultFeatures = true;
+  buildFeatures = [ "crypto-openssl" ];
+
   env.ASSET_OUT_DIR = "target";
 
   postInstall = ''
