From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/32] python3Packages.{nvidia-cutlass-dsl-libs-base,nvidia-cutlass-dsl}: 4.8.1 -> 4.9.0
Date: Mon, 28 Dec 2026 03:58:38 +0000
Message-ID: <608339.patch.1a7f0310c248@nixpkgs.nixlore.dev>
In-Reply-To: <608339@nixpkgs.nixlore.dev>
References: <608339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608339/commits/1a7f0310c248b74804d0879f95f843593d1bc910
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228035838.yPCOPgNmda9Ameo_jKkyYoLuY8iuBnDKvop97A2TpEA@z>

Assisted-by: Freehand (OpenAI gpt-6.3-astra)
---
 .../nvidia-cutlass-dsl-libs-base/default.nix  | 122 ++++++------------
 .../nvidia-cutlass-dsl-libs-base/prefetch.sh  |  75 +++++------
 .../nvidia-cutlass-dsl/default.nix            |   2 +-
 3 files changed, 74 insertions(+), 125 deletions(-)

diff --git a/pkgs/development/python-modules/nvidia-cutlass-dsl-libs-base/default.nix b/pkgs/development/python-modules/nvidia-cutlass-dsl-libs-base/default.nix
index 217c7471527f..03e7354e0553 100644
--- a/pkgs/development/python-modules/nvidia-cutlass-dsl-libs-base/default.nix
+++ b/pkgs/development/python-modules/nvidia-cutlass-dsl-libs-base/default.nix
@@ -13,13 +13,12 @@
 
   # dependencies
   cuda-bindings,
-  numpy,
-  protobuf,
+  packaging,
   typing-extensions,
 }:
 
 let
-  version = "4.8.1";
+  version = "4.9.0";
 
   inherit (stdenv.hostPlatform) system;
 
@@ -32,79 +31,66 @@ let
 
   pyShortVersion = "cp${builtins.replaceStrings [ "." ] [ "" ] python.pythonVersion}";
 
+  abi = pyShortVersion + lib.optionalString python.isFreeThreaded "t";
+
   # Which CUDA toolkit flavor of the `_cutlass_ir` extension module to ship.
   ctk = "cu${cudaPackages.cudaMajorVersion}";
 
   hashes = {
-    base = {
-      x86_64-linux = {
-        cp311 = "sha256-BPYNSBXUC4WI3BK8WFcpI2GfG5VHk2GV6AY0qUaMD7I=";
-        cp312 = "sha256-rC/Yx/o9be0AkX+ny6hoYGEAXajEcDxqKeA8FQRUOQk=";
-        cp313 = "sha256-M02LIZ/5UER55Q74b62qVpWhHyGoflyHp1NUsNa6EPw=";
-        cp314 = "sha256-FpQaRNTop2M9vmbT5bZO1ME2E0vxT9V9uEy99XCS5ys=";
-      };
-      aarch64-linux = {
-        cp311 = "sha256-jVG64HLtg89VmoooM11A60Dx/vXgURxAXZ4dpv0rEyA=";
-        cp312 = "sha256-xjEviy8ardlZoCdtrzxLrMBceDxuoRGYWe1OvTwH47E=";
-        cp313 = "sha256-e8GZoCRBdoSbGpccvDf8QWT3C3Ehp7QmycQr3yQDyxk=";
-        cp314 = "sha256-6EscpqE4pPRitAugVUsBf7ztO26CUzNRLZ4bAdZRj4k=";
-      };
-    };
+    base = "sha256-8vKdt2U0uZR57LpYT9y17MSH1WgnC7HO4JyeZrx1U0E=";
+    core = "sha256-eq+4u3H+kYGi6GQ0QKz472mSPpGGfE+HXYCv9UM6bso=";
     cu12 = {
       x86_64-linux = {
-        cp311 = "sha256-36i+ILJXv7UKiEOSgncXa2mljsOg/PItfUgl8sOD7YE=";
-        cp312 = "sha256-RAuIc5Egxl2WxfFbvklqO9fCY5KHTVr2Bh04SX+Exww=";
-        cp313 = "sha256-SdKmQTrvabYGve08S8SBIzVCufk83iQfhpWn6mK08ig=";
-        cp314 = "sha256-4h2V54yA9jyQ6wBIFFiZSQbvD3/R60q1eyNCWzjUx6E=";
+        cp311 = "sha256-ph5OJo1lQi2p/FyV5Ow4b50VsLHXt5wkY4j6smu+2AA=";
+        cp312 = "sha256-U1+QlT02r3BLcu13JZ26k2ZMEUgHCXVobR0yqmrNi1c=";
+        cp313 = "sha256-J/ME0y+0IhOs6usSDmc+fcND3+sWnMf3SJfFjzCEKGQ=";
+        cp314 = "sha256-HrGQwqcgu6qyh/mRggvjb1rYrs/+WXotAQnDBTagfek=";
+        cp314t = "sha256-gFqL+JpJPZbj9OPDNw7oSCRM0vKC3sbroV6NdO2uHiM=";
       };
       aarch64-linux = {
-        cp311 = "sha256-cKwOEJGDh+WxsyuzvAjqVlVsTlAMOJ3GiheMXU6Y898=";
-        cp312 = "sha256-yJ2f+VdOlFYeF74jwMBtZ/we22pLw+sGfzih3B9oK24=";
-        cp313 = "sha256-JJspR/UA0TrsVivVJ8mRNcQ7UgMy2YLwR6hmYefGqSk=";
-        cp314 = "sha256-5NPnwH3+nVf4WmI4U7+PDkU85wYTB5vx6b5o2g7weso=";
+        cp311 = "sha256-0oHkqWvULdJr25XtDAiIl+7EF4GwymJCEFeRmj/CAio=";
+        cp312 = "sha256-ZaCsU4mK4DOQe1gyDQtOgvLITRrnB1dBdAkKp42HNdM=";
+        cp313 = "sha256-9PRzDijDH1iQX2Cif9r4NepWNRcJNbtWZc1dhaFQ/NM=";
+        cp314 = "sha256-uvmCYtvECcuUx+m9lPaqfJZrL4UHkDgJePPQ6an703s=";
+        cp314t = "sha256-OZ/EnFMy1/RLsW7apBYP9jb2f4f3bJvHdRcIFVn2cos=";
       };
     };
     cu13 = {
       x86_64-linux = {
-        cp311 = "sha256-lpzbjs/oyLUYEAH39IQp991THUPGYJrljr+MkoGFz08=";
-        cp312 = "sha256-UBkaOB2MwTkzc64LyHmwrvqaJWwjwi1PocL+Pf5XvJA=";
-        cp313 = "sha256-4GN/x+wfEZz4j8QtUAfHf3b1J8uCCSDkdmW8GTt4sL4=";
-        cp314 = "sha256-MdfyXJG+4kqXWM1pmmdSafuKWSlTh2ApvujD5Hj3dls=";
+        cp311 = "sha256-Orr3B5T9sijgQhbVyEwi5C6Pkg2w5H4n/SUXkZ724gE=";
+        cp312 = "sha256-Xm6ni6upO90Us+F565TaemcBleUJd8eorCgsoTO9N/E=";
+        cp313 = "sha256-VmmjFdgLyHhkjLjYLo7oLt5QUdmTNdv9TyeerIMK/yw=";
+        cp314 = "sha256-BpP3SEeHR3Bdf99gZjX6d/aXW6qSnVlm8dRoi6yzJq8=";
+        cp314t = "sha256-q5RzIM69/05P77gaeJdPfk3rCCqGc61X8LYdYy2koZ8=";
       };
       aarch64-linux = {
-        cp311 = "sha256-DwqjlOshARNMRKljO+p3ba8xXy/qKrcjzMbJEU+J1+o=";
-        cp312 = "sha256-hiN4wMUaOvLgU7NjZWUBsG+aVPd37uW+jABG14C2aVY=";
-        cp313 = "sha256-19hf9CHYMTSu8FZz6aRolJ/v2KfMr345AR9b/7mNmJA=";
-        cp314 = "sha256-D/KolD4SQ7kzXm0YXOyEHeJzPwwH+FCKVBizv7mEYPk=";
+        cp311 = "sha256-EYy1wTu47gcuI4G9Pv+FWi3Vee6jvQR6k7SQ8L1w3b8=";
+        cp312 = "sha256-Wr7zEW3Y0cesTmmd+en38xukm3VvQ139gX12bQtCiP0=";
+        cp313 = "sha256-emfAoTGPgpoLjsF28jqWA+9jk9x3gQIJ7JaRG4P4IK0=";
+        cp314 = "sha256-WBH9HHK3IF8NBEk/jVfaOtmMm29uTxisJGHqEUO/2Jo=";
+        cp314t = "sha256-UQrm4Tmo/4tCHmlw2oJVWyKQlOLbZzM7my03YMv7mDA=";
       };
     };
-    core = "sha256-usxnYOMobbRH1Fcg0yrlisLmzsreEVI0XveEstXkRDE=";
   };
 
-  fetchLibsWheel =
+  fetchUniversalWheel =
     flavor:
     fetchPypi {
       pname = "nvidia_cutlass_dsl_libs_${flavor}";
-      inherit version platform;
+      inherit version;
       format = "wheel";
-      dist = pyShortVersion;
-      python = pyShortVersion;
-      abi = pyShortVersion;
-      hash =
-        hashes.${flavor}.${system}.${pyShortVersion}
-          or (throw "No ${flavor} hash specified for '${system}.${pyShortVersion}'");
+      python = "py3";
+      dist = "py3";
+      hash = hashes.${flavor};
     };
 
-  # Pure-Python `cutlass` sources. They unpack into the very same
-  # `nvidia_cutlass_dsl/dsl_packages/cutlass` directory as the wheels above, so all of them have to
-  # end up in a single prefix.
-  coreWheel = fetchPypi {
-    pname = "nvidia_cutlass_dsl_libs_core";
-    inherit version;
+  ctkWheel = fetchPypi {
+    pname = "nvidia_cutlass_dsl_libs_${ctk}";
+    inherit version platform abi;
     format = "wheel";
-    python = "py3";
-    dist = "py3";
-    hash = hashes.core;
+    dist = pyShortVersion;
+    python = pyShortVersion;
+    hash = hashes.${ctk}.${system}.${abi} or (throw "No ${ctk} hash specified for '${system}.${abi}'");
   };
 in
 buildPythonPackage {
@@ -112,7 +98,7 @@ buildPythonPackage {
   inherit version;
   format = "wheel";
 
-  src = fetchLibsWheel "base";
+  src = fetchUniversalWheel "base";
 
   pythonRemoveDeps = [
     # just a wrapper for cudaPackages.cuda_nvdisasm
@@ -121,13 +107,9 @@ buildPythonPackage {
     # Bundled below
     "nvidia-cutlass-dsl-libs-core"
   ];
-  pythonRelaxDeps = [
-    "protobuf"
-  ];
   dependencies = [
     cuda-bindings
-    numpy
-    protobuf
+    packaging
     typing-extensions
   ];
 
@@ -137,43 +119,21 @@ buildPythonPackage {
     unzip
   ];
 
-  autoPatchelfIgnoreMissingDeps = [
-    # libmlir_cuda_runtime.so links libcuda.so.1
-    # autoAddDriverRunpath bakes the driver path into the runpath; tell autoPatchelfHook not to fail
-    # on it.
-    "libcuda.so.1"
-  ];
-
   postInstall =
     # Merge in the remaining halves of the `cutlass` package: the pure-Python sources and the
     # CUDA-toolkit-flavored `_cutlass_ir` extension along with its runtime libraries.
     ''
-      for wheel in ${coreWheel} ${fetchLibsWheel ctk}; do
+      for wheel in ${fetchUniversalWheel "core"} ${ctkWheel}; do
         unzip -qq "$wheel" -d "$out/${python.sitePackages}" -x '*.dist-info/*'
       done
     ''
-    # `_mlir_libs/__init__.py` locates `libcute_dsl_runtime.so` by walking up to a parent directory
-    # named `nvidia_cutlass_dsl`.
-    # That walk comes up empty when `cutlass` is imported through the top-level symlink created
-    # below, which leaves `CUTE_DSL_LIBS` unset, so point it at the real location instead.
-    + ''
-      substituteInPlace "$out/${python.sitePackages}/nvidia_cutlass_dsl/dsl_packages/cutlass/_mlir/_mlir_libs/__init__.py" \
-        --replace-fail \
-          "    nvidia_root = None" \
-          "    nvidia_root = Path(\"$out/${python.sitePackages}/nvidia_cutlass_dsl\")"
-    ''
-    # The wheels ship `cutlass` and `iket` nested under `nvidia_cutlass_dsl/dsl_packages/`, exposed
-    # at the top level via `nvidia_cutlass_dsl_packages.pth`.
     # Python only processes `.pth` files in directories registered as site dirs by `site.py`, not in
     # PYTHONPATH entries.
     # In nixpkgs, `buildPythonPackage` propagates dependencies via PYTHONPATH (see python's
     # setup-hook), so any downstream consumer (e.g. flash-attn) would not see the `cutlass` module.
     # `withPackages` envs work fine because they merge everything into a real site dir.
-    # Symlinking them to the site-packages root makes them importable in both modes.
     + ''
-      for pkg in "$out/${python.sitePackages}"/nvidia_cutlass_dsl/dsl_packages/*; do
-        ln -s "nvidia_cutlass_dsl/dsl_packages/$(basename "$pkg")" "$out/${python.sitePackages}/"
-      done
+      ln -s nvidia_cutlass_dsl/dsl_packages/cutlass "$out/${python.sitePackages}/"
     '';
 
   pythonImportsCheck = [ "cutlass" ];
diff --git a/pkgs/development/python-modules/nvidia-cutlass-dsl-libs-base/prefetch.sh b/pkgs/development/python-modules/nvidia-cutlass-dsl-libs-base/prefetch.sh
index cb79353ac11a..3031b882d58a 100755
--- a/pkgs/development/python-modules/nvidia-cutlass-dsl-libs-base/prefetch.sh
+++ b/pkgs/development/python-modules/nvidia-cutlass-dsl-libs-base/prefetch.sh
@@ -1,49 +1,38 @@
 #! /usr/bin/env nix-shell
-#! nix-shell -i sh -p jq
+#! nix-shell -i bash -p curl jq
 
-# Abort on the first failure: without this, a 404 would silently emit an empty hash.
-set -eu
+set -euo pipefail
 
 pname="nvidia-cutlass-dsl-libs-base"
-outfile="${pname}-hashes.nix"
-# Clear file
-rm -f $outfile
-
-# The `base` wheel is the one fetched by the derivation itself, the `cu*` ones are fetched by
-# `fetchLibsWheel` and merged in `postInstall`.
-prefetch() {
-  package_attr="python${1}Packages.${pname}"
-  echo "Fetching $3 hash for $package_attr on $2"
-
-  expr="(import <nixpkgs> { system = \"$2\"; }).$package_attr.src.url"
-  url=$(NIX_PATH=.. nix-instantiate --eval -E "$expr" | jq -r)
-  # The project name appears both in the directory and in the file name, hence the `g` flag.
-  url=$(echo "$url" | sed "s/nvidia_cutlass_dsl_libs_base/nvidia_cutlass_dsl_libs_$3/g")
-
-  sha256=$(nix-prefetch-url "$url")
-  hash=$(nix-hash --to-sri --type sha256 "$sha256")
-
-  echo -e "  cp${1} = \"${hash}\";" >>$outfile
-  echo
+version=$(nix-instantiate --eval --json "$(dirname "$0")/../../../.." \
+  -A "python3Packages.${pname}.version" | jq -er .)
+
+wheelHash() {
+  local filename="${package//-/_}-${version}-$1.whl" sha256
+  sha256=$(jq -er --arg filename "$filename" \
+    '.urls[] | select(.filename == $filename and (.yanked | not)) | .digests.sha256' <<< "$release")
+  nix-hash --to-sri --type sha256 "$sha256"
 }
 
-for flavor in "base" "cu12" "cu13"; do
-  echo "${flavor} = {" >>$outfile
-  for system in "x86_64-linux" "aarch64-linux"; do
-    echo "${system} = {" >>$outfile
-    for python_version in "311" "312" "313" "314"; do
-      prefetch "$python_version" "$system" "$flavor"
-    done
-    echo "};" >>$outfile
-  done
-  echo "};" >>$outfile
-done
-
-# The `core` wheel is pure-Python (`py3-none-any`), so it needs no such matrix.
-echo "Fetching core hash"
-version=$(NIX_PATH=.. nix-instantiate --eval -E \
-  "(import <nixpkgs> { }).python3Packages.${pname}.version" | jq -r)
-sha256=$(nix-prefetch-url \
-  "https://files.pythonhosted.org/packages/py3/n/nvidia_cutlass_dsl_libs_core/nvidia_cutlass_dsl_libs_core-${version}-py3-none-any.whl")
-hash=$(nix-hash --to-sri --type sha256 "$sha256")
-echo "core = \"${hash}\";" >>$outfile
+for flavor in base core cu12 cu13; do
+  package="nvidia-cutlass-dsl-libs-${flavor}"
+  release=$(curl -fsSL "https://pypi.org/pypi/${package}/${version}/json")
+  case "$flavor" in
+    base|core)
+      hash=$(wheelHash py3-none-any)
+      echo "    $flavor = \"$hash\";"
+      ;;
+    cu*)
+      echo "    $flavor = {"
+      for arch in x86_64 aarch64; do
+        echo "      $arch-linux = {"
+        for abi in cp311 cp312 cp313 cp314 cp314t; do
+          hash=$(wheelHash "${abi%t}-${abi}-manylinux_2_28_${arch}")
+          echo "        $abi = \"$hash\";"
+        done
+        echo "      };"
+      done
+      echo "    };"
+      ;;
+  esac
+done > "${pname}-hashes.nix"
diff --git a/pkgs/development/python-modules/nvidia-cutlass-dsl/default.nix b/pkgs/development/python-modules/nvidia-cutlass-dsl/default.nix
index 4158a2aaef5f..2b4290f5a5a8 100644
--- a/pkgs/development/python-modules/nvidia-cutlass-dsl/default.nix
+++ b/pkgs/development/python-modules/nvidia-cutlass-dsl/default.nix
@@ -21,7 +21,7 @@ buildPythonPackage (finalAttrs: {
     format = "wheel";
     python = "py3";
     dist = "py3";
-    hash = "sha256-Q+1Gsh0VGqZDxnZUV8cxCCe5OMHPRdUQmgFS3k7wYic=";
+    hash = "sha256-6+nYNRTyMW+Cb6lIvc0ZJVEBrTZFiillQmKYtdBDAZA=";
   };
 
   pythonRemoveDeps = [
