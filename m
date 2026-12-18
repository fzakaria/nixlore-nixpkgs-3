From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcotp: switch from libgcrypt to openssl
Date: Fri, 18 Dec 2026 14:29:28 +0000
Message-ID: <604229.patch.3c3ab0a8fe8f@nixpkgs.nixlore.dev>
In-Reply-To: <604229@nixpkgs.nixlore.dev>
References: <604229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604229/commits/3c3ab0a8fe8fe73d97455f72ca766b1bd37a1569
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcotp/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libcotp/package.nix b/pkgs/by-name/li/libcotp/package.nix
index 3f65cd8ff155..e18dead20cf7 100644
--- a/pkgs/by-name/li/libcotp/package.nix
+++ b/pkgs/by-name/li/libcotp/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   cmake,
   pkg-config,
-  libgcrypt,
+  openssl,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "libcotp";
@@ -19,13 +19,17 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-qHHrINqH+bq7af/5lUwnj/VYkwunr+4WCBocwq60hPM=";
   };
 
-  buildInputs = [ libgcrypt ];
+  buildInputs = [ openssl ];
 
   nativeBuildInputs = [
     cmake
     pkg-config
   ];
 
+  cmakeFlags = [
+    "-DHMAC_WRAPPER=openssl"
+  ];
+
   meta = {
     description = "C library that generates TOTP and HOTP";
     homepage = "https://github.com/paolostivanin/libcotp";
