From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/26] sequoia-chameleon-gnupg: use OpenSSL crypto backend
Date: Sat, 05 Dec 2026 22:12:50 +0000
Message-ID: <598119.patch.27c6d5c1bc83@nixpkgs.nixlore.dev>
In-Reply-To: <598119@nixpkgs.nixlore.dev>
References: <598119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598119/commits/27c6d5c1bc8314c19dbd7ed14d8933927636f4ce
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix b/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix
index d8ed0c5cae38..c5c7fa8326f9 100644
--- a/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix
+++ b/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix
@@ -5,7 +5,7 @@
   pkg-config,
   capnproto,
   makeWrapper,
-  nettle_3,
+  openssl,
   aws-lc,
   sqlite,
   gnupg,
@@ -36,11 +36,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
-    nettle_3
+    openssl
     aws-lc
     sqlite
   ];
 
+  # Disable Nettle in favor of OpenSSL's PQC support
+  buildNoDefaultFeatures = true;
+  buildFeatures = [
+    "crypto-openssl"
+    "dane"
+  ];
+
   env.ASSET_OUT_DIR = "target";
 
   postInstall = ''
