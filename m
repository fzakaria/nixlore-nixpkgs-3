From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/28] sequoia-sop: use OpenSSL crypto backend
Date: Sat, 05 Dec 2026 22:12:33 +0000
Message-ID: <598119.patch.0a2b48935123@nixpkgs.nixlore.dev>
In-Reply-To: <598119@nixpkgs.nixlore.dev>
References: <598119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598119/commits/0a2b489351230288e662caa5d64c3ef3a30463db
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/se/sequoia-sop/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/sequoia-sop/package.nix b/pkgs/by-name/se/sequoia-sop/package.nix
index 326f02e4990d..0e832bdbb1b8 100644
--- a/pkgs/by-name/se/sequoia-sop/package.nix
+++ b/pkgs/by-name/se/sequoia-sop/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   fetchFromGitLab,
-  nettle_3,
+  openssl,
   nix-update-script,
   installShellFiles,
   rustPlatform,
@@ -32,11 +32,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
-    nettle_3
+    openssl
     sqlite
   ];
 
-  buildFeatures = [ "cli" ];
+  # Disable Nettle in favor of OpenSSL's PQC support
+  buildNoDefaultFeatures = true;
+  buildFeatures = [
+    "cli"
+    "crypto-openssl"
+  ];
 
   env.ASSET_OUT_DIR = "target";
 
