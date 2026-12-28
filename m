From: "AStephan" <alex.stephan@usd.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dillo: switch from libressl to openssl, remove other crypto options
Date: Mon, 28 Dec 2026 22:05:57 +0000
Message-ID: <608686.patch.523f4e2a79f5@nixpkgs.nixlore.dev>
In-Reply-To: <608686@nixpkgs.nixlore.dev>
References: <608686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608686/commits/523f4e2a79f5790f268eeff0457946d8f07c495b
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dillo/package.nix | 16 +---------------
 1 file changed, 1 insertion(+), 15 deletions(-)

diff --git a/pkgs/by-name/di/dillo/package.nix b/pkgs/by-name/di/dillo/package.nix
index d48d66f85a22..c98fdfa60ca2 100644
--- a/pkgs/by-name/di/dillo/package.nix
+++ b/pkgs/by-name/di/dillo/package.nix
@@ -6,26 +6,12 @@
   libjpeg,
   libpng,
   libwebp,
-  libressl,
-  mbedtls,
   openssl,
   pkg-config,
   stdenv,
   which,
   nix-update-script,
-  # Configurable options
-  tlsLibrary ? "libressl",
 }:
-
-let
-  ssl =
-    {
-      "libressl" = libressl;
-      "mbedtls" = mbedtls;
-      "openssl" = openssl;
-    }
-    .${tlsLibrary} or (throw "Unrecognized tlsLibrary option: ${tlsLibrary}");
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "dillo";
   version = "3.3.0";
@@ -48,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     libjpeg
     libpng
     libwebp
-    ssl
+    openssl
     fltk_1_3
   ];
 
