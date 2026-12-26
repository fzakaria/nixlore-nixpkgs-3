From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.nvidia-cutlass-dsl: 4.8.1 -> 4.9.1
Date: Sat, 26 Dec 2026 02:37:35 +0000
Message-ID: <607476.patch.ee0160a1d977@nixpkgs.nixlore.dev>
In-Reply-To: <607476@nixpkgs.nixlore.dev>
References: <607476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607476/commits/ee0160a1d9778d93dba38b37e9928ef49cd4fd33
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NVIDIA/cutlass/compare/v4.8.1...v4.9.1

Changelog: https://github.com/NVIDIA/cutlass/releases/tag/v4.9.1

Track the universal base wheel, add nvidia-cutlass-dsl-tools for the upstream IKET tools split, and support free-threaded CPython 3.14 wheels.
---
 .../nvidia-cutlass-dsl-libs-base/default.nix  |  86 +++++++--------
 .../nvidia-cutlass-dsl-libs-base/prefetch.sh  |  81 ++++++++------
 .../nvidia-cutlass-dsl-tools/default.nix      | 100 ++++++++++++++++++
 .../nvidia-cutlass-dsl-tools/prefetch.sh      |  46 ++++++++
 .../nvidia-cutlass-dsl/default.nix            |   9 +-
 pkgs/top-level/python-packages.nix            |   2 +
 6 files changed, 248 insertions(+), 76 deletions(-)
 create mode 100644 pkgs/development/python-modules/nvidia-cutlass-dsl-tools/default.nix
 create mode 100755 pkgs/development/python-modules/nvidia-cutlass-dsl-tools/prefetch.sh

diff --git a/pkgs/development/python-modules/nvidia-cutlass-dsl-libs-base/default.nix b/pkgs/development/python-modules/nvidia-cutlass-dsl-libs-base/default.nix
index 217c7471527f..5ed18f418d2f 100644
--- a/pkgs/development/python-modules/nvidia-cutlass-dsl-libs-base/default.nix
+++ b/pkgs/development/python-modules/nvidia-cutlass-dsl-libs-base/default.nix
@@ -14,12 +14,12 @@
   # dependencies
   cuda-bindings,
   numpy,
-  protobuf,
+  packaging,
   typing-extensions,
 }:
 
 let
-  version = "4.8.1";
+  version = "4.9.1";
 
   inherit (stdenv.hostPlatform) system;
 
@@ -31,57 +31,49 @@ let
     .${system} or (throw "nvidia-cutlass-dsl-libs-base is not supported on ${system}");
 
   pyShortVersion = "cp${builtins.replaceStrings [ "." ] [ "" ] python.pythonVersion}";
+  pyAbiVersion = pyShortVersion + lib.optionalString python.isFreeThreaded "t";
 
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
+    base = "sha256-lq24DdnvHWDJIuZFQ7B0WsM+6mshhSYo7hBLGvG50x0=";
     cu12 = {
       x86_64-linux = {
-        cp311 = "sha256-36i+ILJXv7UKiEOSgncXa2mljsOg/PItfUgl8sOD7YE=";
-        cp312 = "sha256-RAuIc5Egxl2WxfFbvklqO9fCY5KHTVr2Bh04SX+Exww=";
-        cp313 = "sha256-SdKmQTrvabYGve08S8SBIzVCufk83iQfhpWn6mK08ig=";
-        cp314 = "sha256-4h2V54yA9jyQ6wBIFFiZSQbvD3/R60q1eyNCWzjUx6E=";
+        cp311 = "sha256-2merNDtOjaW5ijmFj5P4fJcrxjWqVEcXpxooVACx3qs=";
+        cp312 = "sha256-hB3ma0Aq5R5V+4bstqWwhAfRjcaru0gJB9XPWXx2cL0=";
+        cp313 = "sha256-H2gs1DPP38fkA/x+FaXTsdbzrRkFV2WAbJlHautulO8=";
+        cp314 = "sha256-oz9Gi+OMrxTOo7/5iijHiu01bOeYE2+SH8wK7eVJBnI=";
+        cp314t = "sha256-docbJafK2Kany7gYlbEGGCU2Iy9jwCAGPJfBzpNMl+4=";
       };
       aarch64-linux = {
-        cp311 = "sha256-cKwOEJGDh+WxsyuzvAjqVlVsTlAMOJ3GiheMXU6Y898=";
-        cp312 = "sha256-yJ2f+VdOlFYeF74jwMBtZ/we22pLw+sGfzih3B9oK24=";
-        cp313 = "sha256-JJspR/UA0TrsVivVJ8mRNcQ7UgMy2YLwR6hmYefGqSk=";
-        cp314 = "sha256-5NPnwH3+nVf4WmI4U7+PDkU85wYTB5vx6b5o2g7weso=";
+        cp311 = "sha256-Clp/ztMDVNGWVO8EUHdoybaM8PdIHgmC8RYafHMnLQ4=";
+        cp312 = "sha256-mGXXbErf8SW6VhYZAFZNI81GjBMgHS7b4FdAlN/m4go=";
+        cp313 = "sha256-oF+HqVWIGjBRuisrMEVrtIqEUyT6PnWeG0c+NVTBMfM=";
+        cp314 = "sha256-gMiGoT7USpLzyFxzXsLsxh/7KPjEd0AY6Zv341dM8Xs=";
+        cp314t = "sha256-5Di+SojLd2dtJbeANh1/zSqdG5ZjZfPJ+2dFnb88j2g=";
       };
     };
     cu13 = {
       x86_64-linux = {
-        cp311 = "sha256-lpzbjs/oyLUYEAH39IQp991THUPGYJrljr+MkoGFz08=";
-        cp312 = "sha256-UBkaOB2MwTkzc64LyHmwrvqaJWwjwi1PocL+Pf5XvJA=";
-        cp313 = "sha256-4GN/x+wfEZz4j8QtUAfHf3b1J8uCCSDkdmW8GTt4sL4=";
-        cp314 = "sha256-MdfyXJG+4kqXWM1pmmdSafuKWSlTh2ApvujD5Hj3dls=";
+        cp311 = "sha256-jkacyRGZoYfijAb8N8OpD2LnR5cg/KMFyVJYm3Gq5AQ=";
+        cp312 = "sha256-Rke9zyqA14WMe3aPTTauga419li4LD7T91ExFmzOSSo=";
+        cp313 = "sha256-3UkGo1WDSWtx7o4ILOMunBCVUAdIM3EwJIDc8visStM=";
+        cp314 = "sha256-bQruwKtqu+2o6xCXoERC1ykjdr4qfoXkqapAdsoF2rk=";
+        cp314t = "sha256-yDKByciny2q/u/9talEzK1JsAQKtK8hujDAHoYKBBAA=";
       };
       aarch64-linux = {
-        cp311 = "sha256-DwqjlOshARNMRKljO+p3ba8xXy/qKrcjzMbJEU+J1+o=";
-        cp312 = "sha256-hiN4wMUaOvLgU7NjZWUBsG+aVPd37uW+jABG14C2aVY=";
-        cp313 = "sha256-19hf9CHYMTSu8FZz6aRolJ/v2KfMr345AR9b/7mNmJA=";
-        cp314 = "sha256-D/KolD4SQ7kzXm0YXOyEHeJzPwwH+FCKVBizv7mEYPk=";
+        cp311 = "sha256-1/oFfprgHrODcWqWetdyK+tiqsCC7sMIjbplO9OxCaM=";
+        cp312 = "sha256-E+POM5WqzGWyfVD1aXv+Skq/SmuDSKiorGk4O4YCaLU=";
+        cp313 = "sha256-F8MwDWJr43aUGMCJlZCLeIrAmFd0MgMPmeEqF9QFy5I=";
+        cp314 = "sha256-0K9EGe+jQJWUcSqA0/3JSdTHSeVlr8xhCCYdPsRp2Gw=";
+        cp314t = "sha256-n40rb58K4IdEoMg6wYjLhl09R7lEabk9atzyP72Sa7o=";
       };
     };
-    core = "sha256-usxnYOMobbRH1Fcg0yrlisLmzsreEVI0XveEstXkRDE=";
+    core = "sha256-KOYHRl8O3IXnPbyss8VNL7KTn2y/y+M8wQA11rdZ9Lc=";
   };
 
-  fetchLibsWheel =
+  fetchCudaLibsWheel =
     flavor:
     fetchPypi {
       pname = "nvidia_cutlass_dsl_libs_${flavor}";
@@ -89,10 +81,10 @@ let
       format = "wheel";
       dist = pyShortVersion;
       python = pyShortVersion;
-      abi = pyShortVersion;
+      abi = pyAbiVersion;
       hash =
-        hashes.${flavor}.${system}.${pyShortVersion}
-          or (throw "No ${flavor} hash specified for '${system}.${pyShortVersion}'");
+        hashes.${flavor}.${system}.${pyAbiVersion}
+          or (throw "No ${flavor} hash specified for '${system}.${pyAbiVersion}'");
     };
 
   # Pure-Python `cutlass` sources. They unpack into the very same
@@ -112,7 +104,14 @@ buildPythonPackage {
   inherit version;
   format = "wheel";
 
-  src = fetchLibsWheel "base";
+  src = fetchPypi {
+    pname = "nvidia_cutlass_dsl_libs_base";
+    inherit version;
+    format = "wheel";
+    python = "py3";
+    dist = "py3";
+    hash = hashes.base;
+  };
 
   pythonRemoveDeps = [
     # just a wrapper for cudaPackages.cuda_nvdisasm
@@ -121,13 +120,10 @@ buildPythonPackage {
     # Bundled below
     "nvidia-cutlass-dsl-libs-core"
   ];
-  pythonRelaxDeps = [
-    "protobuf"
-  ];
   dependencies = [
     cuda-bindings
     numpy
-    protobuf
+    packaging
     typing-extensions
   ];
 
@@ -148,7 +144,7 @@ buildPythonPackage {
     # Merge in the remaining halves of the `cutlass` package: the pure-Python sources and the
     # CUDA-toolkit-flavored `_cutlass_ir` extension along with its runtime libraries.
     ''
-      for wheel in ${coreWheel} ${fetchLibsWheel ctk}; do
+      for wheel in ${coreWheel} ${fetchCudaLibsWheel ctk}; do
         unzip -qq "$wheel" -d "$out/${python.sitePackages}" -x '*.dist-info/*'
       done
     ''
@@ -162,8 +158,8 @@ buildPythonPackage {
           "    nvidia_root = None" \
           "    nvidia_root = Path(\"$out/${python.sitePackages}/nvidia_cutlass_dsl\")"
     ''
-    # The wheels ship `cutlass` and `iket` nested under `nvidia_cutlass_dsl/dsl_packages/`, exposed
-    # at the top level via `nvidia_cutlass_dsl_packages.pth`.
+    # The wheels ship `cutlass` nested under `nvidia_cutlass_dsl/dsl_packages/`, exposed at the top
+    # level via `nvidia_cutlass_dsl_packages.pth`.
     # Python only processes `.pth` files in directories registered as site dirs by `site.py`, not in
     # PYTHONPATH entries.
     # In nixpkgs, `buildPythonPackage` propagates dependencies via PYTHONPATH (see python's
diff --git a/pkgs/development/python-modules/nvidia-cutlass-dsl-libs-base/prefetch.sh b/pkgs/development/python-modules/nvidia-cutlass-dsl-libs-base/prefetch.sh
index cb79353ac11a..ad9cb558a0aa 100755
--- a/pkgs/development/python-modules/nvidia-cutlass-dsl-libs-base/prefetch.sh
+++ b/pkgs/development/python-modules/nvidia-cutlass-dsl-libs-base/prefetch.sh
@@ -1,49 +1,70 @@
 #! /usr/bin/env nix-shell
-#! nix-shell -i sh -p jq
+#! nix-shell -i sh -p curl jq
 
 # Abort on the first failure: without this, a 404 would silently emit an empty hash.
 set -eu
 
 pname="nvidia-cutlass-dsl-libs-base"
 outfile="${pname}-hashes.nix"
+script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
+nixpkgs_root=$(CDPATH= cd -- "$script_dir/../../../.." && pwd)
+version=$(NIX_PATH="nixpkgs=$nixpkgs_root" nix-instantiate --eval -E \
+  "(import <nixpkgs> { config.allowUnfree = true; }).python3Packages.${pname}.version" | jq -r)
+
 # Clear file
-rm -f $outfile
+rm -f "$outfile"
 
-# The `base` wheel is the one fetched by the derivation itself, the `cu*` ones are fetched by
-# `fetchLibsWheel` and merged in `postInstall`.
-prefetch() {
-  package_attr="python${1}Packages.${pname}"
-  echo "Fetching $3 hash for $package_attr on $2"
+release_json() {
+  curl -fsSL "https://pypi.org/pypi/$1/$version/json"
+}
 
-  expr="(import <nixpkgs> { system = \"$2\"; }).$package_attr.src.url"
-  url=$(NIX_PATH=.. nix-instantiate --eval -E "$expr" | jq -r)
-  # The project name appears both in the directory and in the file name, hence the `g` flag.
-  url=$(echo "$url" | sed "s/nvidia_cutlass_dsl_libs_base/nvidia_cutlass_dsl_libs_$3/g")
+# Set `json` to the release's PyPI JSON before calling this function.
+prefetch() {
+  filename=$1
+  url=$(printf '%s' "$json" | jq -r --arg filename "$filename" \
+    '.urls[] | select(.filename == $filename) | .url')
+  if [ -z "$url" ]; then
+    echo "error: no wheel named $filename in the PyPI release for version $version" >&2
+    exit 1
+  fi
 
   sha256=$(nix-prefetch-url "$url")
-  hash=$(nix-hash --to-sri --type sha256 "$sha256")
-
-  echo -e "  cp${1} = \"${hash}\";" >>$outfile
-  echo
+  nix-hash --to-sri --type sha256 "$sha256"
 }
 
-for flavor in "base" "cu12" "cu13"; do
-  echo "${flavor} = {" >>$outfile
+# Since 4.9.0, the base wheel is pure Python and no longer has a Python/platform matrix.
+json=$(release_json "$pname")
+filename="nvidia_cutlass_dsl_libs_base-${version}-py3-none-any.whl"
+echo "Fetching $filename"
+hash=$(prefetch "$filename")
+echo "base = \"$hash\";" >>"$outfile"
+echo >>"$outfile"
+
+# The `cu*` wheels are fetched by `fetchCudaLibsWheel` and merged in `postInstall`.
+for flavor in "cu12" "cu13"; do
+  json=$(release_json "nvidia-cutlass-dsl-libs-$flavor")
+  echo "${flavor} = {" >>"$outfile"
   for system in "x86_64-linux" "aarch64-linux"; do
-    echo "${system} = {" >>$outfile
-    for python_version in "311" "312" "313" "314"; do
-      prefetch "$python_version" "$system" "$flavor"
+    case "$system" in
+      "x86_64-linux") platform="manylinux_2_28_x86_64" ;;
+      "aarch64-linux") platform="manylinux_2_28_aarch64" ;;
+    esac
+    echo "  ${system} = {" >>"$outfile"
+    for abi_version in "311" "312" "313" "314" "314t"; do
+      python_version=${abi_version%t}
+      filename="nvidia_cutlass_dsl_libs_${flavor}-${version}-cp${python_version}-cp${abi_version}-${platform}.whl"
+      echo "Fetching $filename"
+      hash=$(prefetch "$filename")
+      echo "    cp${abi_version} = \"${hash}\";" >>"$outfile"
     done
-    echo "};" >>$outfile
+    echo "  };" >>"$outfile"
   done
-  echo "};" >>$outfile
+  echo "};" >>"$outfile"
 done
 
-# The `core` wheel is pure-Python (`py3-none-any`), so it needs no such matrix.
-echo "Fetching core hash"
-version=$(NIX_PATH=.. nix-instantiate --eval -E \
-  "(import <nixpkgs> { }).python3Packages.${pname}.version" | jq -r)
-sha256=$(nix-prefetch-url \
-  "https://files.pythonhosted.org/packages/py3/n/nvidia_cutlass_dsl_libs_core/nvidia_cutlass_dsl_libs_core-${version}-py3-none-any.whl")
-hash=$(nix-hash --to-sri --type sha256 "$sha256")
-echo "core = \"${hash}\";" >>$outfile
+# The `core` wheel is pure Python (`py3-none-any`), so it needs no such matrix.
+json=$(release_json "nvidia-cutlass-dsl-libs-core")
+filename="nvidia_cutlass_dsl_libs_core-${version}-py3-none-any.whl"
+echo "Fetching $filename"
+hash=$(prefetch "$filename")
+echo "core = \"$hash\";" >>"$outfile"
diff --git a/pkgs/development/python-modules/nvidia-cutlass-dsl-tools/default.nix b/pkgs/development/python-modules/nvidia-cutlass-dsl-tools/default.nix
new file mode 100644
index 000000000000..7314bcefa8c9
--- /dev/null
+++ b/pkgs/development/python-modules/nvidia-cutlass-dsl-tools/default.nix
@@ -0,0 +1,100 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchPypi,
+  python,
+
+  # nativeBuildInputs
+  autoAddDriverRunpath,
+  autoPatchelfHook,
+
+  # shared version
+  nvidia-cutlass-dsl-libs-base,
+}:
+
+let
+  inherit (nvidia-cutlass-dsl-libs-base) version;
+  inherit (stdenv.hostPlatform) system;
+
+  platform =
+    {
+      x86_64-linux = "manylinux_2_28_x86_64";
+      aarch64-linux = "manylinux_2_28_aarch64";
+    }
+    .${system} or (throw "nvidia-cutlass-dsl-tools is not supported on ${system}");
+
+  pyShortVersion = "cp${builtins.replaceStrings [ "." ] [ "" ] python.pythonVersion}";
+  pyAbiVersion = pyShortVersion + lib.optionalString python.isFreeThreaded "t";
+
+  hashes = {
+    x86_64-linux = {
+      cp311 = "sha256-zymExLOZht7iK0WYcRi/D/rRtWCLYvLAU/YbxadMbwQ=";
+      cp312 = "sha256-vEHPlADvESUHwQjbSrwHFgmtIYq8rkw0Ituc+h3LqyQ=";
+      cp313 = "sha256-Uf7cxMB7Dyc1zrreVL2aupt1MjTHv47ujWIJ+kLwtTc=";
+      cp314 = "sha256-KM2g865kgtahViSqlBS81rU4Mq/5tmfFT8zCoBK0AJM=";
+      cp314t = "sha256-gFBzwKdmeEQsFjXPqT/nitE89fSu0sisdRF/H5Q6lm8=";
+    };
+    aarch64-linux = {
+      cp311 = "sha256-uvGk4FT6H7/azCFUMN+ZAtCDs+o/aujaARjgZnoMc7w=";
+      cp312 = "sha256-yDC2ZIVQ1jTKn4FJGPH+50BGQyPiGgif/ABDLyWHjxA=";
+      cp313 = "sha256-sdD426EhKSI9nRBEmrYgAtKrBiXXIT3IIbaBST3BJ84=";
+      cp314 = "sha256-DSX1bLTwn/RIUClgHic1gwNrvHmritD/jG9GYcgmKoQ=";
+      cp314t = "sha256-vA/T4HvniJPtXI0rMatYRl76iDuGGp5iXwR18oXQCD8=";
+    };
+  };
+in
+buildPythonPackage (finalAttrs: {
+  pname = "nvidia-cutlass-dsl-tools";
+  inherit version;
+  format = "wheel";
+
+  src = fetchPypi {
+    pname = "nvidia_cutlass_dsl_tools";
+    inherit version platform;
+    format = "wheel";
+    dist = pyShortVersion;
+    python = pyShortVersion;
+    abi = pyAbiVersion;
+    hash =
+      hashes.${system}.${pyAbiVersion}
+        or (throw "No tools wheel hash specified for '${system}.${pyAbiVersion}'");
+  };
+
+  nativeBuildInputs = [
+    autoAddDriverRunpath
+    autoPatchelfHook
+  ];
+
+  autoPatchelfIgnoreMissingDeps = [
+    "libcuda.so.1"
+  ];
+
+  # The wheel uses a .pth file to expose `tool_packages/iket`. Python does not process .pth files
+  # in directories supplied through PYTHONPATH, so also expose `iket` with a direct symlink.
+  postInstall = ''
+    ln -s nvidia_cutlass_dsl_tools/tool_packages/iket "$out/${python.sitePackages}/iket"
+  '';
+
+  pythonImportsCheck = [ "iket" ];
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    export PYTHONPATH="$out/${python.sitePackages}''${PYTHONPATH:+:$PYTHONPATH}"
+    $out/bin/run-iket --help >/dev/null
+  '';
+
+  meta = {
+    description = "In-Kernel Event Tracing tools for the NVIDIA CUTLASS Python DSL";
+    homepage = "https://github.com/NVIDIA/cutlass";
+    changelog = "https://github.com/NVIDIA/cutlass/blob/v${finalAttrs.version}/CHANGELOG.md";
+    mainProgram = "run-iket";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.nvidiaCutlassDsl;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+    platforms = [
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
+  };
+})
diff --git a/pkgs/development/python-modules/nvidia-cutlass-dsl-tools/prefetch.sh b/pkgs/development/python-modules/nvidia-cutlass-dsl-tools/prefetch.sh
new file mode 100755
index 000000000000..007e7f421636
--- /dev/null
+++ b/pkgs/development/python-modules/nvidia-cutlass-dsl-tools/prefetch.sh
@@ -0,0 +1,46 @@
+#! /usr/bin/env nix-shell
+#! nix-shell -i sh -p curl jq
+
+# Abort on the first failure: without this, a 404 would silently emit an empty hash.
+set -eu
+
+pname="nvidia-cutlass-dsl-tools"
+outfile="${pname}-hashes.nix"
+script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
+nixpkgs_root=$(CDPATH= cd -- "$script_dir/../../../.." && pwd)
+version=$(NIX_PATH="nixpkgs=$nixpkgs_root" nix-instantiate --eval -E \
+  "(import <nixpkgs> { config.allowUnfree = true; }).python3Packages.${pname}.version" | jq -r)
+
+# Clear file
+rm -f "$outfile"
+
+json=$(curl -fsSL "https://pypi.org/pypi/$pname/$version/json")
+
+prefetch() {
+  filename=$1
+  url=$(printf '%s' "$json" | jq -r --arg filename "$filename" \
+    '.urls[] | select(.filename == $filename) | .url')
+  if [ -z "$url" ]; then
+    echo "error: no wheel named $filename in the PyPI release for version $version" >&2
+    exit 1
+  fi
+
+  sha256=$(nix-prefetch-url "$url")
+  nix-hash --to-sri --type sha256 "$sha256"
+}
+
+for system in "x86_64-linux" "aarch64-linux"; do
+  case "$system" in
+    "x86_64-linux") platform="manylinux_2_28_x86_64" ;;
+    "aarch64-linux") platform="manylinux_2_28_aarch64" ;;
+  esac
+  echo "${system} = {" >>"$outfile"
+  for abi_version in "311" "312" "313" "314" "314t"; do
+    python_version=${abi_version%t}
+    filename="nvidia_cutlass_dsl_tools-${version}-cp${python_version}-cp${abi_version}-${platform}.whl"
+    echo "Fetching $filename"
+    hash=$(prefetch "$filename")
+    echo "  cp${abi_version} = \"${hash}\";" >>"$outfile"
+  done
+  echo "};" >>"$outfile"
+done
diff --git a/pkgs/development/python-modules/nvidia-cutlass-dsl/default.nix b/pkgs/development/python-modules/nvidia-cutlass-dsl/default.nix
index 4158a2aaef5f..34c23e5c73fe 100644
--- a/pkgs/development/python-modules/nvidia-cutlass-dsl/default.nix
+++ b/pkgs/development/python-modules/nvidia-cutlass-dsl/default.nix
@@ -6,6 +6,9 @@
 
   # dependencies
   nvidia-cutlass-dsl-libs-base,
+
+  # optional-dependencies
+  nvidia-cutlass-dsl-tools,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -21,7 +24,7 @@ buildPythonPackage (finalAttrs: {
     format = "wheel";
     python = "py3";
     dist = "py3";
-    hash = "sha256-Q+1Gsh0VGqZDxnZUV8cxCCe5OMHPRdUQmgFS3k7wYic=";
+    hash = "sha256-4Ut7Wd2N1D8B5zo7gtiKUQIK9aN/IJ/yV3dZG6sm6eQ=";
   };
 
   pythonRemoveDeps = [
@@ -33,6 +36,10 @@ buildPythonPackage (finalAttrs: {
     nvidia-cutlass-dsl-libs-base
   ];
 
+  optional-dependencies = {
+    tools = [ nvidia-cutlass-dsl-tools ];
+  };
+
   # Fix `ModuleNotFoundError: No module named 'nvidia_cutlass_dsl'` when
   # importing. It is not needed in Nixpkgs since nvidia-cutlass-dsl-libs-base
   # handles the import and path changes itself.
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5c34845ec436..8071aa2a3baf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12680,6 +12680,8 @@ self: super: with self; {
     callPackage ../development/python-modules/nvidia-cutlass-dsl-libs-base
       { };
 
+  nvidia-cutlass-dsl-tools = callPackage ../development/python-modules/nvidia-cutlass-dsl-tools { };
+
   nvidia-cutlass-operators = callPackage ../development/python-modules/nvidia-cutlass-operators { };
 
   nvidia-dali = callPackage ../development/python-modules/nvidia-dali { };
