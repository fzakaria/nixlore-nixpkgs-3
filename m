From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libisds: switch from gpgme and libgcrypt to openssl
Date: Sat, 19 Dec 2026 10:56:47 +0000
Message-ID: <604606.patch.8ed9a7755cc6@nixpkgs.nixlore.dev>
In-Reply-To: <604606@nixpkgs.nixlore.dev>
References: <604606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604606/commits/8ed9a7755cc60d9d89e83d7b1ea754d1e832e995
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libisds/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libisds/package.nix b/pkgs/by-name/li/libisds/package.nix
index 1a99cb241907..fd0c4fbe37cd 100644
--- a/pkgs/by-name/li/libisds/package.nix
+++ b/pkgs/by-name/li/libisds/package.nix
@@ -3,8 +3,6 @@
   stdenv,
   fetchurl,
   expat,
-  gpgme,
-  libgcrypt,
   libxml2,
   libxslt,
   curl,
@@ -22,12 +20,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   configureFlags = [
     "--with-docbook-xsl-stylesheets=${docbook_xsl}/xml/xsl/docbook"
+    "--enable-openssl-backend"
   ];
 
   buildInputs = [
     expat
-    gpgme
-    libgcrypt
     libxml2
     libxslt
     curl
