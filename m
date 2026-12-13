From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.numcodecs: 0.16.5 -> 0.17.1
Date: Sun, 13 Dec 2026 12:22:41 +0000
Message-ID: <601825.patch.d56ca2bd53d3@nixpkgs.nixlore.dev>
In-Reply-To: <601825@nixpkgs.nixlore.dev>
References: <601825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601825/commits/d56ca2bd53d34e9e11b2653aa2aac56442a17979
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/zarr-developers/numcodecs/compare/v0.16.5...v0.17.1

Fixes https://github.com/NixOS/nixpkgs/issues/600813
---
 .../python-modules/numcodecs/default.nix      | 51 ++++++++++++-------
 pkgs/top-level/python-packages.nix            |  6 ++-
 2 files changed, 39 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/numcodecs/default.nix b/pkgs/development/python-modules/numcodecs/default.nix
index cb929017b2fb..a9f52d80bf19 100644
--- a/pkgs/development/python-modules/numcodecs/default.nix
+++ b/pkgs/development/python-modules/numcodecs/default.nix
@@ -5,15 +5,23 @@
   fetchFromGitHub,
 
   # build-system
-  setuptools,
   setuptools-scm,
   cython,
+  meson-python,
   py-cpuinfo,
 
+  # nativeBuildInputs
+  pkg-config,
+
   # dependencies
   numpy,
   typing-extensions,
 
+  # buildInputs
+  c-blosc,
+  lz4,
+  zstd,
+
   # optional-dependencies
   crc32c,
   google-crc32c,
@@ -22,15 +30,14 @@
 
   # tests
   msgpack,
-  python,
   pytestCheckHook,
+  pytest-cov-stub,
   importlib-metadata,
-  zstd,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "numcodecs";
-  version = "0.16.5";
+  version = "0.17.1";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -38,16 +45,20 @@ buildPythonPackage (finalAttrs: {
     repo = "numcodecs";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-H/sds2Unnk0MSORFPY5ye2ASx4ub0w522BikCxeYbwo=";
+    hash = "sha256-IuZDwXsXDPW48doJutemsyNRgjBI5Cy7U6KKKlX0YXA=";
   };
 
   build-system = [
-    setuptools
     setuptools-scm
     cython
+    meson-python
     py-cpuinfo
   ];
 
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
   dependencies = [
     numpy
     typing-extensions
@@ -61,27 +72,33 @@ buildPythonPackage (finalAttrs: {
     # zfpy = [ zfpy ];
   };
 
-  preBuild = lib.optionalString (stdenv.hostPlatform.isx86 && !stdenv.hostPlatform.avx2Support) ''
-    export DISABLE_NUMCODECS_AVX2=1
+  buildInputs = [
+    c-blosc
+    lz4
+    zstd
+  ];
+  mesonFlags = [
+    (lib.mesonBool "avx2" (stdenv.hostPlatform.isx86 && !stdenv.hostPlatform.avx2Support))
+  ]
+  ++ map (feat: lib.mesonOption "system_${feat}" "enabled") [
+    "blosc"
+    "lz4"
+    "zstd"
+  ];
+
+  preBuild = ''
+    patchShebangs src/numcodecs/_build_utils/
   '';
 
   nativeCheckInputs = [
     pytestCheckHook
+    pytest-cov-stub
     importlib-metadata
     pyzstd
     zstd
   ]
   ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
-  disabledTestPaths = [
-    # https://github.com/zarr-developers/numcodecs/issues/815
-    "numcodecs/tests/test_pcodec.py"
-  ];
-
-  # https://github.com/NixOS/nixpkgs/issues/255262
-  preCheck = "pushd $out/${python.sitePackages}";
-  postCheck = "popd";
-
   meta = {
     homepage = "https://github.com/zarr-developers/numcodecs";
     changelog = "https://github.com/zarr-developers/numcodecs/releases/tag/${finalAttrs.src.tag}";
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5c759c0f95b1..ac8cb6bde971 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12561,7 +12561,11 @@ self: super: with self; {
   numbagg = callPackage ../development/python-modules/numbagg { };
 
   numcodecs = callPackage ../development/python-modules/numcodecs {
-    inherit (pkgs) zstd;
+    inherit (pkgs)
+      c-blosc
+      lz4
+      zstd
+      ;
   };
 
   numdifftools = callPackage ../development/python-modules/numdifftools { };
