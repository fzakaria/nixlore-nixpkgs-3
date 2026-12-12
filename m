From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] unvanquished: fix for nettle_4
Date: Sat, 12 Dec 2026 15:19:58 +0000
Message-ID: <601400.patch.a630d0bd0423@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/a630d0bd042344857310abdb1f73bdbefe7da23a
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151958.hHyJWVOpuG0jGbtMqrmn6F09nRNe8zdIVKBZnZs869Y@z>

---
 pkgs/by-name/un/unvanquished/package.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/un/unvanquished/package.nix b/pkgs/by-name/un/unvanquished/package.nix
index e907c722d4cb..36ac8a87e652 100644
--- a/pkgs/by-name/un/unvanquished/package.nix
+++ b/pkgs/by-name/un/unvanquished/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchzip,
   fetchFromGitHub,
+  fetchpatch,
   sdl3,
   buildFHSEnv,
   cmake,
@@ -24,7 +25,7 @@
   lua5_2_compat,
   makeDesktopItem,
   ncurses,
-  nettle,
+  nettle_4,
   openal,
   opusfile,
   zlib,
@@ -152,6 +153,17 @@ stdenv.mkDerivation rec {
     copyDesktopItems
   ];
 
+  patches = [
+    (fetchpatch {
+      # nettle 4 compat
+      # https://github.com/DaemonEngine/Daemon/pull/1973
+      url = "https://github.com/DaemonEngine/Daemon/commit/379d88a0687995b6cb6074368fcc68c163e5242d.patch";
+      hash = "sha256-E6Uu9k+w5FifUSE4M5LYODJwKDPWCGSfOmFvSLmAFiI=";
+      stripLen = 1;
+      extraPrefix = "daemon/";
+    })
+  ];
+
   buildInputs = [
     gmp
     libGL
@@ -159,7 +171,7 @@ stdenv.mkDerivation rec {
     ncurses
     geoip
     lua5_2_compat
-    nettle
+    nettle_4
     curl
     sdl3
     freetype
