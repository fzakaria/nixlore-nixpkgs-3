From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] python3Packages.wand: 0.7.3 -> 0.7.4
Date: Sat, 12 Dec 2026 15:19:45 +0000
Message-ID: <601400.patch.800027383d99@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/800027383d99112bfa1d1c863eea4c39e0588599
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151945.CFI7CJzLmisx5tkPvaVqgYMJAjDmcuLPkKDUTo7TX4g@z>

Diff: https://github.com/emcconville/wand/compare/0.7.3...0.7.4

Changelog: https://docs.wand-py.org/en/0.7.4/changes.html
---
 pkgs/development/python-modules/wand/default.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/wand/default.nix b/pkgs/development/python-modules/wand/default.nix
index c1bb243bf103..484fd33dccc6 100644
--- a/pkgs/development/python-modules/wand/default.nix
+++ b/pkgs/development/python-modules/wand/default.nix
@@ -3,7 +3,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
   imagemagickBig,
   pytestCheckHook,
   setuptools,
@@ -11,24 +10,16 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "wand";
-  version = "0.7.3";
+  version = "0.7.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "emcconville";
     repo = "wand";
     tag = finalAttrs.version;
-    hash = "sha256-Ckoa1d9Nh5tSQVmrcCkI/Xn/dEYaj/6gyMPnmO/Joao=";
+    hash = "sha256-WhdCyALa6zUSm6TaKrPCE12zNxMWQM/6B10qv+437UA=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "imagemagick-7.1.2-37-compat.patch";
-      url = "https://github.com/emcconville/wand/commit/5478d93006ebeaec67cc38f105b3a7a7bb116c6a.patch";
-      hash = "sha256-ycAWZDNNSNYo4Z6To5WH+L3oCFS+pBYxMTVyV1lhkEU=";
-    })
-  ];
-
   postPatch = ''
     substituteInPlace wand/api.py --replace-fail \
       "magick_home = os.environ.get('MAGICK_HOME')" \
