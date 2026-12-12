From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] gavl: fix for nettle_4
Date: Sat, 12 Dec 2026 15:19:58 +0000
Message-ID: <601400.patch.2c5bc1855a49@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/2c5bc1855a495e34f8481127685826aa3595554d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151958.AcnUriCXVIEEBpDgDwsjFiMbinpeTMhT0lzVSXwW3bs@z>

---
 pkgs/by-name/ga/gavl/package.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ga/gavl/package.nix b/pkgs/by-name/ga/gavl/package.nix
index 06663d21f57d..2565d711d3ca 100644
--- a/pkgs/by-name/ga/gavl/package.nix
+++ b/pkgs/by-name/ga/gavl/package.nix
@@ -2,13 +2,14 @@
   autoreconfHook,
   doxygen,
   fetchFromGitHub,
+  fetchpatch,
   gnutls,
   lib,
   libdrm,
   libGL,
   libGLU,
   libpng,
-  nettle,
+  nettle_4,
   pkg-config,
   stdenv,
   zlib,
@@ -25,6 +26,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-nvgBsUiSF6+voMzo5XRWHig2Iq8DD2hVV5hWodGxgQo=";
   };
 
+  patches = [
+    (fetchpatch {
+      # nettle 4 compat
+      url = "https://github.com/bplaum/gavl/commit/0d2fb32914be97da389be4b693de036fd0da5b1b.patch";
+      hash = "sha256-ILs/CX8UdOyJeFJKx9LFQFFnrtXliU7bGHQHq3kU/2E=";
+    })
+  ];
+
   strictDeps = true;
   __structuredAttrs = true;
 
@@ -40,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGL
     libGLU
     libpng
-    nettle
+    nettle_4
     zlib
   ];
 
