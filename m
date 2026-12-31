From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pystemmer: 3.1.0 -> 3.2.1
Date: Thu, 31 Dec 2026 06:30:56 +0000
Message-ID: <609717.patch.4797c43c41f3@nixpkgs.nixlore.dev>
In-Reply-To: <609717@nixpkgs.nixlore.dev>
References: <609717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609717/commits/4797c43c41f367542faa9908d0b22f2fafda9a2f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231063056.9ft1TLPdxujV5os6GOcDegpuuT0xdQcb8Tr6VysQFXw@z>

Diff: https://github.com/snowballstem/pystemmer/compare/v3.1.0...v3.2.1
---
 .../python-modules/pystemmer/default.nix      | 19 ++-----------------
 1 file changed, 2 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/pystemmer/default.nix b/pkgs/development/python-modules/pystemmer/default.nix
index bacebb41627b..3c16a81fddaf 100644
--- a/pkgs/development/python-modules/pystemmer/default.nix
+++ b/pkgs/development/python-modules/pystemmer/default.nix
@@ -2,7 +2,6 @@
   lib,
   python,
   fetchFromGitHub,
-  fetchpatch2,
   buildPythonPackage,
   cython,
   setuptools,
@@ -11,30 +10,16 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pystemmer";
-  version = "3.1.0";
+  version = "3.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "snowballstem";
     repo = "pystemmer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GPPl6ioB9sB2y8G2hYfu2ksR+D9xNJjK6glMADLnr7M=";
+    hash = "sha256-N32cOiuzS2NEBkeuW7gLLVUclgL5EExPVEBW0DAtEDQ=";
   };
 
-  patches = [
-    # These 2 patches should be removed on the next version bump after 3.1.0
-    (fetchpatch2 {
-      name = "libstemmer-3.1-algorithms.patch";
-      url = "https://github.com/snowballstem/pystemmer/commit/301c074791708ab2c479808b410480c34183cd9a.patch?full_index=1";
-      hash = "sha256-830nep2gjlVuVaepsHIkzL/U4fejwK0jH+WujLrOfUs=";
-    })
-    (fetchpatch2 {
-      name = "dont-hard-code-algorithms-doctest.patch";
-      url = "https://github.com/snowballstem/pystemmer/commit/77ee7b34fdcd61c78146ae4c6e536a63755db0e6.patch?full_index=1";
-      hash = "sha256-eEfNFpD6T+prokVnpAOx4rABCPS5YXdbG3xKdJzb48M=";
-    })
-  ];
-
   build-system = [
     cython
     setuptools
