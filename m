From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.numpy: 2.5.5 -> 2.6.0
Date: Tue, 29 Dec 2026 10:50:51 +0000
Message-ID: <608874.patch.e688a4eb0d40@nixpkgs.nixlore.dev>
In-Reply-To: <608874@nixpkgs.nixlore.dev>
References: <608874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608874/commits/e688a4eb0d40b4fae678e85ac30e386564938aa2
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229105051.giYzqeSXVGNel6teJ8N4HxAZNUVO1xH_ALbFvS8JmxM@z>

Diff: https://github.com/numpy/numpy/compare/v2.5.5...v2.6.0

Changelog: https://github.com/numpy/numpy/releases/tag/v2.6.0
---
 pkgs/development/python-modules/numpy/default.nix | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/numpy/default.nix b/pkgs/development/python-modules/numpy/default.nix
index 31d968466728..cfe79f3bff5f 100644
--- a/pkgs/development/python-modules/numpy/default.nix
+++ b/pkgs/development/python-modules/numpy/default.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   python,
   buildPythonPackage,
   writeTextFile,
@@ -41,7 +40,7 @@ assert blas.isILP64 == lapack.isILP64;
 
 buildPythonPackage (finalAttrs: {
   pname = "numpy";
-  version = "2.5.5";
+  version = "2.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -49,19 +48,9 @@ buildPythonPackage (finalAttrs: {
     repo = "numpy";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-I7miNrY1occ/HcT2Ib55kVw3PS2GyfrE3t1M0JEXgv0=";
+    hash = "sha256-tUsbMmPYITUJTkoCcD7sSckmZvUnQXYnlDJIYiyjO4E=";
   };
 
-  patches = [
-    # Fix for test failure on i686. Remove with next release.
-    # Upstream report: https://github.com/numpy/numpy/issues/32060
-    # Upstream PR: https://github.com/numpy/numpy/pull/32064
-    (fetchpatch {
-      url = "https://github.com/numpy/numpy/commit/0e1dce62e27f79be9d6552487787a19b7f95cfbf.patch";
-      hash = "sha256-mQjf6y/mLSgx9+G70/r9U3VJg5zIrl/6ANQhpP2LGmg=";
-    })
-  ];
-
   postPatch = ''
     # remove needless reference to full Python path stored in built wheel
     substituteInPlace numpy/meson.build \
