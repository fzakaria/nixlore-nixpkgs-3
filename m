From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] zoom: fix fonts with Debian patches, unbreak
Date: Mon, 14 Dec 2026 16:55:20 +0000
Message-ID: <602395.patch.805f1f6ab30f@nixpkgs.nixlore.dev>
In-Reply-To: <602395@nixpkgs.nixlore.dev>
References: <602395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602395/commits/805f1f6ab30fb39520b175ed09b2ed2dd394b9e1
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/zo/zoom/package.nix | 55 ++++++++++++++++++++++++++++++--
 1 file changed, 52 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/zo/zoom/package.nix b/pkgs/by-name/zo/zoom/package.nix
index 52133e858854..e1684c930d7d 100644
--- a/pkgs/by-name/zo/zoom/package.nix
+++ b/pkgs/by-name/zo/zoom/package.nix
@@ -2,10 +2,16 @@
   lib,
   stdenv,
   fetchurl,
+  fetchDebianPatch,
+  autoreconfHook,
+  pkg-config,
   perl,
   fontconfig,
   freetype,
+  libxft,
   libxrender,
+  libpng,
+  zlib,
   libxext,
   libx11,
   libsm,
@@ -22,8 +28,51 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-8pZ/HAVV341K6QRDUC0UzzO2rGW2AvSZ++Pp445V27w=";
   };
 
+  # Debian's patches: Xft fonts through pkg-config (the X core font zoom
+  # otherwise needs is usually missing), anti-aliasing and crash fixes
+  patches =
+    map
+      (
+        patch:
+        fetchDebianPatch {
+          pname = "zoom-player";
+          version = "1.1.5~dfsg";
+          debianRevision = "6";
+          patch = "${patch.name}.patch";
+          inherit (patch) hash;
+        }
+      )
+      [
+        {
+          name = "avoid-v6-set-colours-crash";
+          hash = "sha256-GhEOrF6Lz20s88/d07UUcz8aFvL4Nus6lfShqFCWdy8=";
+        }
+        {
+          name = "acinclude";
+          hash = "sha256-m7HPpbD/UD/Sth1gQ4he7l45BdY5OjBH12SjGkG2d04=";
+        }
+        {
+          name = "restore-return";
+          hash = "sha256-MzfLie/6EObLrA8yFKqU2TmeXldR0I/3CuvGPRf1jB8=";
+        }
+        {
+          name = "xft-pkg-config";
+          hash = "sha256-m5u61BVtKMp92+LXUwT98IjIWb+H+izNdbQ5yPRJybA=";
+        }
+        {
+          name = "enable-antialiasing";
+          hash = "sha256-fpfn7On+sQHgil+PfJ9xBjsYTbGJyMlzUlaH0zO+huU=";
+        }
+        {
+          name = "static-inline";
+          hash = "sha256-ImR+cqYSBQRrcA3Eo3HEpZkbEGWQm2MF6NDwaulEnmM=";
+        }
+      ];
+
   nativeBuildInputs = [
+    autoreconfHook
     perl
+    pkg-config
     which
   ];
 
@@ -31,18 +80,19 @@ stdenv.mkDerivation (finalAttrs: {
     fontconfig
     freetype
     libice
+    libpng
     libsm
     libx11
     libxext
+    libxft
     libxrender
+    zlib
   ];
 
   strictDeps = true;
   __structuredAttrs = true;
   enableParallelBuilding = true;
 
-  env.CFLAGS = "-fgnu89-inline";
-
   meta = {
     homepage = "https://www.logicalshift.co.uk/unix/zoom/";
     description = "Player for Z-Code, TADS and HUGO stories or games";
@@ -56,6 +106,5 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3;
     platforms = lib.platforms.linux;
     mainProgram = "zoom";
-    broken = true;
   };
 })
