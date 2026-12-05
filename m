From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/28] sequoia-chameleon-gnupg: use OpenSSL crypto backend
Date: Sat, 05 Dec 2026 22:12:52 +0000
Message-ID: <598119.patch.41ba14fdd990@nixpkgs.nixlore.dev>
In-Reply-To: <598119@nixpkgs.nixlore.dev>
References: <598119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598119/commits/41ba14fdd990d844c20efa83b3ecfb4fa399a701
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
