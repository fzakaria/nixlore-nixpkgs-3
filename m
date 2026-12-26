From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 57/57] python3Packages.numcodecs: 0.16.5 -> 0.17.1
Date: Sat, 26 Dec 2026 21:42:54 +0000
Message-ID: <607782.patch.265dc3da14b0@nixpkgs.nixlore.dev>
In-Reply-To: <607782@nixpkgs.nixlore.dev>
References: <607782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607782/commits/265dc3da14b000ead205861a7ddb5106a05c54a1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226214254.J9GT9EyVyvZ14zYCVkdqicX1C2bFw-jFD0M5PDyZvAE@z>

Changelog: https://github.com/zarr-developers/numcodecs/compare/v0.16.5...v0.17.1

Fixes https://github.com/NixOS/nixpkgs/issues/600813

(cherry picked from commit 9012297825f4b336c80eba4b6d3f69ea01e27545)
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
index 8aca208684ca..59c56a40ff37 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12515,7 +12515,11 @@ self: super: with self; {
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
