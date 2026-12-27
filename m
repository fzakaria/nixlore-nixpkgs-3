From: "Linus Karl" <linus@lotz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cfitsio: 4.7.0 -> 4.8.0
Date: Sun, 27 Dec 2026 11:55:10 +0000
Message-ID: <608019.patch.448e8fedf877@nixpkgs.nixlore.dev>
In-Reply-To: <608019@nixpkgs.nixlore.dev>
References: <608019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608019/commits/448e8fedf8774d155748b521d2ea9c1995b145f4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://heasarc.gsfc.nasa.gov/FTP/software/fitsio/c/docs/changes.txt
(cherry picked from commit c27111228dd897078eff9006ee520b4b4914c58f)
---
 pkgs/by-name/cf/cfitsio/package.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/cf/cfitsio/package.nix b/pkgs/by-name/cf/cfitsio/package.nix
index 2159a261404b..6e0643d78e49 100644
--- a/pkgs/by-name/cf/cfitsio/package.nix
+++ b/pkgs/by-name/cf/cfitsio/package.nix
@@ -2,7 +2,6 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  fetchpatch,
   gitUpdater,
   cmake,
   bzip2,
@@ -12,23 +11,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cfitsio";
-  version = "4.7.0";
+  version = "4.8.0";
 
   src = fetchFromGitHub {
     owner = "HEASARC";
     repo = "cfitsio";
     tag = "cfitsio-${finalAttrs.version}";
-    hash = "sha256-k05ylMYf+hsYur3BgNAweMeDc89rsBBtie+P7bd+7qg=";
+    hash = "sha256-hErxE8c1+GVEVS1CUVESGYw5sw5ctl/N2+DR8ZDDehU=";
   };
 
-  patches = [
-    # fix for CVE-2026-115504 can be removed with next release
-    (fetchpatch {
-      url = "https://github.com/heasarc/cfitsio/commit/113781d8aa442cf8d3c27295d9084674b8b039f2.patch";
-      hash = "sha256-Je+z9a0ySQ93vfgGSr/PuqtxY3qPsmuOwVwsTQ3nfyY=";
-    })
-  ];
-
   outputs = [
     "bin"
     "dev"
