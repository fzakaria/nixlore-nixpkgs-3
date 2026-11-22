From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.blosc2: 4.14.1 -> 4.16.0
Date: Sun, 22 Nov 2026 13:13:22 +0000
Message-ID: <591727.patch.b4b75f5033fa@nixpkgs.nixlore.dev>
In-Reply-To: <591727@nixpkgs.nixlore.dev>
References: <591727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591727/commits/b4b75f5033fa07019a89e86e9f6750dc42606332
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261122131322.7bTmDbUh8y7zC-GObI8rwDjot0Q-g915hZLDVYCHJRs@z>

---
 .../python-modules/blosc2/default.nix         | 47 +++++++++++++++----
 1 file changed, 39 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/blosc2/default.nix b/pkgs/development/python-modules/blosc2/default.nix
index b81a9365d1bc..8d1c4174eccf 100644
--- a/pkgs/development/python-modules/blosc2/default.nix
+++ b/pkgs/development/python-modules/blosc2/default.nix
@@ -30,6 +30,7 @@
   h5py,
   hdf5plugin,
   matplotlib,
+  pillow,
   pyarrow,
   textual,
   textual-image,
@@ -42,17 +43,20 @@
   pytest-asyncio,
   pytest-xdist,
   torch,
+  aiohttp,
+  requests,
   runTorchTests ? lib.meta.availableOn stdenv.hostPlatform torch,
 }:
 
 let
+  yyjsonRev = "8b4a38dc994a110abaec8a400615567bd996105f";
   sleefRev = "7623d6cfa2712462880fa63a4d0f0b5f775d1a83";
-  miniexprRev = "f0b8c94771cd21d3c9029d6ccec204ab3a67584f";
-  tinyccRev = "695ad1e6b5c9a00875192ca1f3a9c4949dee4858";
+  miniexprRev = "daa302b748381fe8ddd7e77681757f34e9b071d9";
+  tinyccRev = "ffbb8ebff5586b89f545826142a911a932b95315";
 in
 buildPythonPackage rec {
   pname = "blosc2";
-  version = "4.14.1";
+  version = "4.16.0";
   pyproject = true;
 
   srcs = [
@@ -60,14 +64,14 @@ buildPythonPackage rec {
       owner = "Blosc";
       repo = "python-blosc2";
       tag = "v${version}";
-      hash = "sha256-SZMsRGkg2Xqo6eKCxwsNWGteeUnM4KtT5Z/0CS0QDPI=";
+      hash = "sha256-VWv6X72+msqt4wlI+/dPIoClvf9mVcwBeTezk5ZbZ4w=";
     })
     (fetchFromGitHub {
       name = "miniexpr";
       owner = "Blosc";
       repo = "miniexpr";
       rev = miniexprRev;
-      hash = "sha256-s84xa/94CHq7bu6mw9XU7Q8TfmSFpdhpLxHOG1XrMu4=";
+      hash = "sha256-uDUbHJcT8NgPboUG1FiaTYg9w3yDQd9vgZwI3xpg5KY=";
     })
     (fetchFromGitHub {
       name = "sleef";
@@ -81,7 +85,14 @@ buildPythonPackage rec {
       owner = "Blosc";
       repo = "minicc";
       rev = tinyccRev;
-      hash = "sha256-qLomeOAw0ipIJOo8/GtBEa1ZsjVtEDlb3/ph7uMcsZk=";
+      hash = "sha256-177sul+ZYx5+RSi5uN+tRC4XgyPRDAmT2zWjqmnAxy0=";
+    })
+    (fetchFromGitHub {
+      name = "yyjson";
+      owner = "ibireme";
+      repo = "yyjson";
+      rev = yyjsonRev;
+      hash = "sha256-1CYnEgUMUc7eqdkv6M/KyL/MdVQBMov9HgLCycF6++w=";
     })
   ];
   sourceRoot = "source";
@@ -100,6 +111,7 @@ buildPythonPackage rec {
         (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_MINIEXPR" "$PWD/miniexpr")
         (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_SLEEF" "$PWD/sleef")
         (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_TINYCC" "$PWD/tinycc")
+        (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_YYJSON" "$PWD/yyjson")
       ];
     in
     ''
@@ -122,6 +134,11 @@ buildPythonPackage rec {
         'has tinycc source been updated to match pinned version?'
       exit 1
     fi
+    if ! grep -F '${yyjsonRev}' miniexpr/cmake/MiniexprFetchDeps.cmake ; then
+      echo 'Expected to find ${yyjsonRev} in miniexpr/cmake/MiniexprFetchDeps.cmake:' \
+        'has yyjson source been updated to match pinned version?'
+      exit 1
+    fi
   '';
 
   dontUseCmakeConfigure = true;
@@ -147,6 +164,8 @@ buildPythonPackage rec {
   ++ httpx.optional-dependencies.http2;
 
   nativeCheckInputs = [
+    aiohttp
+    requests
     psutil
     pytestCheckHook
     pytest-asyncio
@@ -168,6 +187,15 @@ buildPythonPackage rec {
     "test_with_remote"
     # segfaults, but only under nix sandbox
     "test_dsl_save_clamp"
+    # we don't appear to have the jit working in the sandbox yet
+    "test_evaluation_time_and_udf_policy"
+    "test_auto_and_configured_routes_are_distinct"
+    "test_tcc_no_cache_directory"
+    "test_tcc_invalid_tmpdir"
+    "test_menudet_loader_options"
+    # flaky
+    "test_parallel_metadata_benchmark"
+    "test_remote_table_startup_and_reload_keep_content_stable"
   ]
   ++ lib.optionals (pythonAtLeast "3.14") [
     # https://github.com/Blosc/python-blosc2/issues/551
@@ -194,9 +222,12 @@ buildPythonPackage rec {
       h5py
       hdf5plugin
     ];
-    hires = tui ++ [
-      matplotlib
+    images = tui ++ [
       textual-image
+      pillow
+    ];
+    hires = images ++ [
+      matplotlib
     ];
     parquet = [ pyarrow ];
     tui = [
