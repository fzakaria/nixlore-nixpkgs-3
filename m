From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] python3Packages.clang: update for clang 23
Date: Sat, 12 Dec 2026 15:19:40 +0000
Message-ID: <601400.patch.71fb42a12c52@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/71fb42a12c52dc11d1dac2131e847738675005f5
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151940.jQz4TP7ADNwLf_IsyKgveAYEYgPucDwPEAoPJq3-aJg@z>

notably, the tests rely on the count of warning log lines emitted by
unittest, unlike the number that pytest would. other than that, fairly
standard changes given upstream's switch to their own pyproject.toml +
hatchling.
---
 .../python-modules/clang/default.nix          | 59 ++++++-------------
 1 file changed, 19 insertions(+), 40 deletions(-)

diff --git a/pkgs/development/python-modules/clang/default.nix b/pkgs/development/python-modules/clang/default.nix
index 58f054c893e3..726d752371d9 100644
--- a/pkgs/development/python-modules/clang/default.nix
+++ b/pkgs/development/python-modules/clang/default.nix
@@ -2,62 +2,41 @@
   lib,
   buildPythonPackage,
   llvmPackages,
-  setuptools,
-  writeText,
-  pytestCheckHook,
+  hatchling,
+  hatch-vcs,
+  unittestCheckHook,
 }:
-
 let
-  libclang = llvmPackages.libclang;
-
-  pyproject_toml = writeText "pyproject.toml" ''
-    [build-system]
-    requires = ["setuptools>=42", "wheel"]
-    build-backend = "setuptools.build_meta"
-  '';
-
-  setup_cfg = writeText "setup.cfg" ''
-    [metadata]
-    name = clang
-    version = ${libclang.version}
-
-    [options]
-    packages = clang
-  '';
+  inherit (llvmPackages) libclang;
 in
-buildPythonPackage {
+buildPythonPackage (finalAttrs: {
   pname = "clang";
   pyproject = true;
 
   inherit (libclang) version src;
 
-  buildInputs = [ setuptools ];
+  build-system = [
+    hatchling
+    hatch-vcs
+  ];
 
-  postUnpack = ''
-    # set source root to python bindings
-    if [ -e "$sourceRoot/clang/bindings/python" ]; then
-      # LLVM 13+ puts clang sources in subdirectory instead of plain tarball
-      sourceRoot="$sourceRoot/clang/bindings/python"
-    else
-      sourceRoot="$sourceRoot/bindings/python"
-    fi
-  '';
+  sourceRoot = "${finalAttrs.src.name}/clang/bindings/python";
 
   postPatch = ''
-    # link in our own build info to build as a python package
-    ln -s ${pyproject_toml} ./pyproject.toml
-    ln -s ${setup_cfg} ./setup.cfg
-
-    # set passed libclang for runtime
-    echo 'Config.set_library_path("${lib.getLib libclang}/lib")' >>./clang/cindex.py
+    substituteInPlace clang/cindex.py --replace-fail \
+      'os.environ.get("LIBCLANG_LIBRARY_PATH")' \
+      'os.environ.get("LIBCLANG_LIBRARY_PATH", "${lib.getLib libclang}/lib")'
   '';
 
-  nativeCheckInputs = [
-    pytestCheckHook
+  nativeCheckInputs = [ unittestCheckHook ];
+  unittestFlags = [
+    "-s"
+    "tests"
+    "-v"
   ];
 
   meta = libclang.meta // {
     description = "Python bindings for the C language family frontend for LLVM";
     maintainers = [ ];
   };
-}
+})
