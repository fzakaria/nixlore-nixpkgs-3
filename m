From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] pike: pin to nettle_3
Date: Sat, 12 Dec 2026 15:19:47 +0000
Message-ID: <601400.patch.348e96ccbfe8@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/348e96ccbfe88670590837a633e96b70943402f3
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151947.Bacg9LZeIJtIX9G3wSewIfidAL7kl2uY5l9c-qD5Py8@z>

---
 pkgs/by-name/pi/pike/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/pike/package.nix b/pkgs/by-name/pi/pike/package.nix
index 39326377a568..87faf4eed54c 100644
--- a/pkgs/by-name/pi/pike/package.nix
+++ b/pkgs/by-name/pi/pike/package.nix
@@ -11,7 +11,7 @@
   flex,
   gmp,
   pcre2,
-  nettle,
+  nettle_3,
   libjpeg,
   libpng,
   libtiff,
@@ -65,7 +65,7 @@ let
       zlib
       ncurses
       libxcrypt-legacy # for libcrypt.so.1
-      nettle # for libnettle and libhogweed
+      nettle_3 # for libnettle and libhogweed
       libnsl # for libnsl.so
     ];
 
@@ -142,7 +142,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     gmp
     pcre2
-    nettle
+    nettle_3
     libjpeg
     libpng
     libtiff
