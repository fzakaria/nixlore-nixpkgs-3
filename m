From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/22] python3Packages.usearch: 2.26.0 -> 2.26.6
Date: Wed, 30 Sep 2026 16:36:42 +0000
Message-ID: <568727.patch.b830a686fbf3@nixpkgs.nixlore.dev>
In-Reply-To: <568727@nixpkgs.nixlore.dev>
References: <568727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568727/commits/b830a686fbf34db0034026ca4d2aae99b276e9a3
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260930163642.0CC28Gi9Qznt5Um6zjuEH7hYvBeEnLJEJf4JLmgA6PE@z>

Diff: https://github.com/unum-cloud/USearch/compare/v2.26.0...v2.26.6

Changelog: https://github.com/unum-cloud/USearch/releases/tag/v2.26.6
---
 pkgs/by-name/us/usearch/package.nix                 | 4 ++--
 pkgs/development/python-modules/usearch/default.nix | 4 ----
 2 files changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/us/usearch/package.nix b/pkgs/by-name/us/usearch/package.nix
index 6f90298d84a7..e7e5e5c2c47d 100644
--- a/pkgs/by-name/us/usearch/package.nix
+++ b/pkgs/by-name/us/usearch/package.nix
@@ -16,7 +16,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "usearch";
-  version = "2.26.0";
+  version = "2.26.6";
 
   outputs = [
     "out"
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     tag = "v${finalAttrs.version}";
     # we need to use the pinned stringzilla because the now removed (or partially by levenshtein replaced) hamming_distance is being used.
     fetchSubmodules = true;
-    hash = "sha256-FsU/e8Aq+ARWV94c8MNJPL/edkde1Lj0cA3dOVrrm/0=";
+    hash = "sha256-NRYMJF8iexxAKDfcDgbDOF3G8dOMvedp4C8HydbYJRE=";
   };
 
   postPatch = ''
diff --git a/pkgs/development/python-modules/usearch/default.nix b/pkgs/development/python-modules/usearch/default.nix
index 46691817f450..efca2d35e8f1 100644
--- a/pkgs/development/python-modules/usearch/default.nix
+++ b/pkgs/development/python-modules/usearch/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   buildPythonPackage,
-  cmake,
   numba,
   numpy,
   numkong,
@@ -37,7 +36,6 @@ buildPythonPackage {
   ];
 
   build-system = [
-    cmake
     pybind11
     setuptools
   ];
@@ -48,8 +46,6 @@ buildPythonPackage {
     tqdm
   ];
 
-  dontUseCmakeConfigure = true;
-
   pythonImportsCheck = [ "usearch" ];
 
   nativeCheckInputs = [
