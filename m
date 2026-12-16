From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] freetype: 2.14.3 -> 2.15.0
Date: Wed, 16 Dec 2026 02:07:03 +0000
Message-ID: <603032.patch.466ca1cd073f@nixpkgs.nixlore.dev>
In-Reply-To: <603032@nixpkgs.nixlore.dev>
References: <603032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603032/commits/466ca1cd073f68b88bd792b29aba1b34bec1f422
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0c0148cbe048952346d4786a6cc69a63bfd44c91)
---
 .../fr/freetype/enable-table-validation.patch |  4 +-
 pkgs/by-name/fr/freetype/package.nix          | 53 +------------------
 2 files changed, 4 insertions(+), 53 deletions(-)

diff --git a/pkgs/by-name/fr/freetype/enable-table-validation.patch b/pkgs/by-name/fr/freetype/enable-table-validation.patch
index bd964c3342d8..e05d9bd02c0b 100644
--- a/pkgs/by-name/fr/freetype/enable-table-validation.patch
+++ b/pkgs/by-name/fr/freetype/enable-table-validation.patch
@@ -3,7 +3,7 @@ Index: freetype-2.10.0/modules.cfg
 --- freetype-2.10.0.orig/modules.cfg
 +++ freetype-2.10.0/modules.cfg
 @@ -120,6 +120,6 @@ AUX_MODULES += cache
- # TrueType GX/AAT table validation.  Needs ftgxval.c below.
+ # TrueType GX/AAT table validation.  Needs `ftgxval.c' below.
  #
 -# AUX_MODULES += gxvalid
 +AUX_MODULES += gxvalid
@@ -11,7 +11,7 @@ Index: freetype-2.10.0/modules.cfg
  # Support for streams compressed with gzip (files with suffix .gz).
  #
 @@ -143,6 +143,6 @@ AUX_MODULES += bzip2
- # OpenType table validation.  Needs ftotval.c below.
+ # OpenType table validation.  Needs `ftotval.c' below.
  #
 -# AUX_MODULES += otvalid
 +AUX_MODULES += otvalid
diff --git a/pkgs/by-name/fr/freetype/package.nix b/pkgs/by-name/fr/freetype/package.nix
index 0a6c98762ef0..465747ed9632 100644
--- a/pkgs/by-name/fr/freetype/package.nix
+++ b/pkgs/by-name/fr/freetype/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchurl,
-  fetchpatch,
   buildPackages,
   pkgsHostHost,
   pkg-config,
@@ -13,7 +12,6 @@
   brotli,
   libpng,
   gnumake,
-  glib,
 
   # FreeType supports LCD filtering (colloquially referred to as sub-pixel rendering).
   # LCD filtering is also known as ClearType and covered by several Microsoft patents.
@@ -40,11 +38,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "freetype";
-  version = "2.14.3";
+  version = "2.15.0";
 
   src = fetchurl {
     url = "mirror://savannah/freetype/freetype-${finalAttrs.version}.tar.xz";
-    hash = "sha256-NrxPHMQTM1No7mVsQq/KZcWjmH6HaMwozxG6d154Wl8=";
+    hash = "sha256-k81H63GcMlEH8tPPCH0GKZ6UTDtIpAtVU3MCME3qHdU=";
   };
 
   propagatedBuildInputs = [
@@ -68,53 +66,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     ./enable-table-validation.patch
-
-    # https://project-zero.issues.chromium.org/issues/505355061
-    # https://gitlab.freedesktop.org/freetype/freetype/-/work_items/1419
-    # https://gitlab.freedesktop.org/freetype/freetype/-/work_items/1420
-    (fetchpatch {
-      name = "truetype-shz-limit-heap-buffer-overflow-part1.patch";
-      url = "https://gitlab.freedesktop.org/freetype/freetype/-/commit/1803559c4ee407d0bcbf2a67dbe96690cee869d2.patch";
-      hash = "sha256-zxtJ2pJz8pNofgYrJ6c8/eZqRvxTotanF2IdU9ckpM4=";
-    })
-    (fetchpatch {
-      name = "truetype-shz-limit-heap-buffer-overflow-part2.patch";
-      url = "https://gitlab.freedesktop.org/freetype/freetype/-/commit/7d600a022e1d813e85a8c94ffd395f6135872267.patch";
-      hash = "sha256-aHE11C9Cr23D2lqNmTVUDA5E07xxUm+AcYdWJG9zLFs=";
-    })
-
-    # https://project-zero.issues.chromium.org/issues/505357209
-    # https://gitlab.freedesktop.org/freetype/freetype/-/work_items/1421
-    (fetchpatch {
-      name = "truetype-iup-integer-overflow.patch";
-      url = "https://gitlab.freedesktop.org/freetype/freetype/-/commit/7974be74d8b5a2fbf99aa88f0461d1f80af51cee.patch";
-      hash = "sha256-b5Px0ALsnC5K1+601YioAjCLkLVXNnvTIZ1aQtCeNoQ=";
-    })
-
-    # https://project-zero.issues.chromium.org/issues/506902245
-    # https://gitlab.freedesktop.org/freetype/freetype/-/work_items/1423
-    # https://gitlab.freedesktop.org/freetype/freetype/-/merge_requests/428
-    (fetchpatch {
-      name = "truetype-variation-handling-signednes-mismatch.patch";
-      url = "https://gitlab.freedesktop.org/freetype/freetype/-/commit/0d45c7f1911bc6db0bf072eea0c8cdccd77bc6b3.patch";
-      hash = "sha256-bw/9O86sZQa+vwdgx2MTqxWi6vjMcRTyC42ba9CaZ3I=";
-    })
-
-    # prerequisite for the below to apply, since this changes formatting of
-    # affected code.
-    (fetchpatch {
-      name = "ftobjs-formatting.patch";
-      url = "https://gitlab.freedesktop.org/freetype/freetype/-/commit/590b77014bd920d0bdf64c039fddbce89a288b83.patch";
-      hash = "sha256-govOzLBzQMAjSKABVFryDnSn2by2f/W9BgGG3o+qSuE=";
-    })
-
-    # https://project-zero.issues.chromium.org/issues/507321912
-    # https://gitlab.freedesktop.org/freetype/freetype/-/work_items/1425
-    (fetchpatch {
-      name = "sub-byte-bitmaps-heap-buffer-over-read.patch";
-      url = "https://gitlab.freedesktop.org/freetype/freetype/-/commit/cbe12767ea73d1006edc75fcd61c0b0d2a88f34e.patch";
-      hash = "sha256-jMeqY9uX7Ryfdd8icGDT4kEKl6aGRWafSN8GzOhGW7g=";
-    })
   ]
   ++ lib.optional useEncumberedCode ./enable-subpixel-rendering.patch;
 
