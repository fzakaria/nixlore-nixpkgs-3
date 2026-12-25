From: "zxkmm" <zxkmm@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] siyuan: 3.8.2 -> 3.9.1
Date: Fri, 25 Dec 2026 15:26:44 +0000
Message-ID: <607257.patch.fd1678520618@nixpkgs.nixlore.dev>
In-Reply-To: <607257@nixpkgs.nixlore.dev>
References: <607257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607257/commits/fd167852061834c1813d9379ae2d0255b3cb014b
X-GitHub-Login: zxkmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: myul <hdx0729@gmail.com>
Assisted-by: Antigravity CLI 1.5.29 (Gemini)
---
 pkgs/by-name/si/siyuan/ocr-assets.json       | 132 ++++++++++++++
 pkgs/by-name/si/siyuan/package.nix           | 178 +++++++++++++------
 pkgs/by-name/si/siyuan/set-pandoc-path.patch |  12 +-
 pkgs/by-name/si/siyuan/update.sh             |  52 ++++++
 4 files changed, 310 insertions(+), 64 deletions(-)
 create mode 100644 pkgs/by-name/si/siyuan/ocr-assets.json
 create mode 100755 pkgs/by-name/si/siyuan/update.sh

diff --git a/pkgs/by-name/si/siyuan/ocr-assets.json b/pkgs/by-name/si/siyuan/ocr-assets.json
new file mode 100644
index 000000000000..56cd4ab59a12
--- /dev/null
+++ b/pkgs/by-name/si/siyuan/ocr-assets.json
@@ -0,0 +1,132 @@
+{
+  "models": [
+    {
+      "path": "tiny/det/inference.onnx",
+      "url": "https://huggingface.co/PaddlePaddle/PP-OCRv6_tiny_det_onnx/resolve/2ba1506c0380b8f0b03dd142459aac66d4421f6c/inference.onnx",
+      "sha256": "193bab7a04fca699a6c82e6abb5b81bdb28177f0abd4062552b04908dafb19f8",
+      "size": 1780590
+    },
+    {
+      "path": "tiny/det/inference.yml",
+      "url": "https://huggingface.co/PaddlePaddle/PP-OCRv6_tiny_det_onnx/resolve/2ba1506c0380b8f0b03dd142459aac66d4421f6c/inference.yml",
+      "sha256": "3ac018be6f97499a08faa3bbdeb33640968d9307f6736d152902747a9f259593",
+      "size": 883
+    },
+    {
+      "path": "tiny/rec/inference.onnx",
+      "url": "https://huggingface.co/PaddlePaddle/PP-OCRv6_tiny_rec_onnx/resolve/2612ab37152ae0a677521bae4e1e3d4fb4cf7c30/inference.onnx",
+      "sha256": "9ef676d6ed3c88256a2d92c640c44f25b0c40947e111b14b8be8f594091563e6",
+      "size": 4462639
+    },
+    {
+      "path": "tiny/rec/inference.yml",
+      "url": "https://huggingface.co/PaddlePaddle/PP-OCRv6_tiny_rec_onnx/resolve/2612ab37152ae0a677521bae4e1e3d4fb4cf7c30/inference.yml",
+      "sha256": "66170210bad538e83fff3c4a3867e547d6bf20b50d64b20347c4b913f3034ea1",
+      "size": 55571
+    }
+  ],
+  "linuxWorker": {
+    "glibc": "2.28",
+    "zigVersion": "0.15.2",
+    "toolchains": {
+      "x86_64": {
+        "url": "https://ziglang.org/download/0.15.2/zig-x86_64-linux-0.15.2.tar.xz",
+        "sha256": "02aa270f183da276e5b5920b1dac44a63f1a49e55050ebde3aecc9eb82f93239",
+        "size": 53733924
+      },
+      "aarch64": {
+        "url": "https://ziglang.org/download/0.15.2/zig-aarch64-linux-0.15.2.tar.xz",
+        "sha256": "958ed7d1e00d0ea76590d27666efbf7a932281b3d7ba0c6b01b0ff26498f667f",
+        "size": 49471996
+      }
+    }
+  },
+  "runtime": {
+    "windows-amd64": {
+      "url": "https://github.com/microsoft/onnxruntime/releases/download/v1.24.3/onnxruntime-win-x64-1.24.3.zip",
+      "sha256": "4fbfb85d0e9de9bb6fb8a9866a7cb477cbad404d889b236931bf3f5d547e5f48",
+      "library": "onnxruntime.dll",
+      "size": 74397435
+    },
+    "windows-arm64": {
+      "url": "https://github.com/microsoft/onnxruntime/releases/download/v1.24.3/onnxruntime-win-arm64-1.24.3.zip",
+      "sha256": "0b9ee92bcd1f82f684b574cb413f27595e0d2f7b96ec6d02b30301f45ad313b0",
+      "library": "onnxruntime.dll",
+      "size": 75093351
+    },
+    "linux-amd64": {
+      "url": "https://github.com/microsoft/onnxruntime/releases/download/v1.24.3/onnxruntime-linux-x64-1.24.3.tgz",
+      "sha256": "4c436a280d650f8bf32c921a2bf4de7c42cc32884c51c90e47de991708bbb5a4",
+      "library": "libonnxruntime.so",
+      "size": 8150413
+    },
+    "linux-arm64": {
+      "url": "https://github.com/microsoft/onnxruntime/releases/download/v1.24.3/onnxruntime-linux-aarch64-1.24.3.tgz",
+      "sha256": "15100fb88b4c692cdd6bf2cca5f4a26a3806cebca8136de6681e2aba4b2ea033",
+      "library": "libonnxruntime.so",
+      "size": 7166580
+    },
+    "darwin-arm64": {
+      "url": "https://github.com/microsoft/onnxruntime/releases/download/v1.24.3/onnxruntime-osx-arm64-1.24.3.tgz",
+      "sha256": "c255663d40755f84b1b86373bdb9870bb65f3a2c3d779b3d7ae31aaa00cebb4f",
+      "library": "libonnxruntime.dylib",
+      "size": 30381891
+    },
+    "darwin-amd64": {
+      "url": "https://github.com/microsoft/onnxruntime/releases/download/v1.23.2/onnxruntime-osx-x86_64-1.23.2.tgz",
+      "sha256": "d10359e16347b57d9959f7e80a225a5b4a66ed7d7e007274a15cae86836485a6",
+      "library": "libonnxruntime.dylib",
+      "size": 11676322
+    }
+  },
+  "runtimeRecovery": {
+    "linux-amd64": {
+      "url": "https://github.com/siyuan-note/siyuan/releases/download/v3.8.11-rc.1/siyuan-3.8.11-rc.1-linux.tar.gz",
+      "sha256": "3970072750eafe9883e6efd2230df360ee91047b0a6ebb19aa41d9fe65ae920b",
+      "format": "tar.gz",
+      "path": "siyuan-3.8.11-rc.1-linux/resources/stage/ocr/runtime/linux-amd64",
+      "runtimeSource": {
+        "algorithm": "sha256",
+        "digest": "4c436a280d650f8bf32c921a2bf4de7c42cc32884c51c90e47de991708bbb5a4",
+        "size": 8150413,
+        "library": "libonnxruntime.so"
+      }
+    },
+    "darwin-amd64": {
+      "url": "https://github.com/siyuan-note/siyuan/releases/download/v3.8.11-rc.1/siyuan-3.8.11-rc.1-mac.dmg",
+      "sha256": "8da9718a3b559ede1d3f589b3a834a113c1e7c0a90a3cc32e2e8e7f555946066",
+      "format": "dmg",
+      "path": "SiYuan.app/Contents/Resources/stage/ocr/runtime/darwin-amd64",
+      "runtimeSource": {
+        "algorithm": "sha256",
+        "digest": "d10359e16347b57d9959f7e80a225a5b4a66ed7d7e007274a15cae86836485a6",
+        "size": 11676322,
+        "library": "libonnxruntime.dylib"
+      }
+    },
+    "darwin-arm64": {
+      "url": "https://github.com/siyuan-note/siyuan/releases/download/v3.8.11-rc.1/siyuan-3.8.11-rc.1-mac-arm64.dmg",
+      "sha256": "3ca837af7e8d8ca56228543c1b9abc5f1bc70379260ca5e1d2a7cedd1a81a4da",
+      "format": "dmg",
+      "path": "SiYuan.app/Contents/Resources/stage/ocr/runtime/darwin-arm64",
+      "runtimeSource": {
+        "algorithm": "sha256",
+        "digest": "c255663d40755f84b1b86373bdb9870bb65f3a2c3d779b3d7ae31aaa00cebb4f",
+        "size": 30381891,
+        "library": "libonnxruntime.dylib"
+      }
+    },
+    "windows-amd64": {
+      "url": "https://github.com/siyuan-note/siyuan/releases/download/v3.8.11-rc.1/siyuan-3.8.11-rc.1-win.exe",
+      "sha256": "cb3a5cf9d1e75477ee0a8e9a7150a2ca62db69e1ef9d37b301e8bee3eae37247",
+      "format": "nsis",
+      "path": "resources/stage/ocr/runtime/windows-amd64",
+      "runtimeSource": {
+        "algorithm": "sha256",
+        "digest": "4fbfb85d0e9de9bb6fb8a9866a7cb477cbad404d889b236931bf3f5d547e5f48",
+        "size": 74397435,
+        "library": "onnxruntime.dll"
+      }
+    }
+  }
+}
diff --git a/pkgs/by-name/si/siyuan/package.nix b/pkgs/by-name/si/siyuan/package.nix
index 908d878dd956..5f92a94008e6 100644
--- a/pkgs/by-name/si/siyuan/package.nix
+++ b/pkgs/by-name/si/siyuan/package.nix
@@ -2,28 +2,32 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchurl,
   buildGoModule,
   replaceVars,
   pandoc,
   nodejs,
-  pnpm_11,
+  pnpm_12,
   fetchPnpmDeps,
   pnpmConfigHook,
   pnpmBuildHook,
-  electron,
+  electron_45,
   makeWrapper,
   makeDesktopItem,
   copyDesktopItems,
-  nix-update-script,
   xdg-utils,
   zip,
+  python3,
+  onnxruntime,
   darwin,
 }:
 
 let
   inherit (stdenv.hostPlatform) isLinux isDarwin system;
 
-  pnpm = pnpm_11;
+  # app/package.json pins pnpm 12 and Electron 45.
+  pnpm = pnpm_12;
+  electron = electron_45;
 
   platformIds = {
     "x86_64-linux" = "linux";
@@ -33,8 +37,8 @@ let
 
   platformId = platformIds.${system} or (throw "Unsupported platform: ${system}");
 
-  # The pandoc archive that electron-builder expects for each platform. We build
-  # it from the Nix pandoc binary, so only the current platform's archive is needed.
+  # electron-builder looks for a pandoc archive with this name; its contents
+  # are a placeholder replaced in installPhase.
   pandocArchives = {
     "linux" = "pandoc-linux-amd64.zip";
     "linux-arm64" = "pandoc-linux-arm64.zip";
@@ -42,23 +46,71 @@ let
   };
 
   pandocArchive = pandocArchives.${platformId};
+
+  # Upstream's beforePack hook downloads the OCR models, which the sandbox
+  # cannot do. This is a copy of upstream's scripts/ocr-assets.json, refreshed
+  # by update.sh.
+  ocrManifest = builtins.fromJSON (builtins.readFile ./ocr-assets.json);
+
+  # Where prepare-ocr.py expects the runtime library, per platform.
+  ocrTarget =
+    {
+      "linux" = "linux-amd64";
+      "linux-arm64" = "linux-arm64";
+      "darwin-arm64" = "darwin-arm64";
+    }
+    .${platformId};
+
+  # Model data only (onnx weights and yml); nothing here is executed.
+  ocrModels = map (entry: {
+    path = entry.path;
+    file = fetchurl {
+      url = entry.url;
+      sha256 = entry.sha256;
+    };
+  }) ocrManifest.models;
+
+  # Place the models where prepare-ocr.py checks them against the manifest.
+  ocrModelCopies = lib.concatMapStringsSep "\n" (m: ''
+    mkdir -p "$(dirname "stage/ocr/models/${m.path}")"
+    cp -f ${m.file} "stage/ocr/models/${m.path}"
+  '') ocrModels;
+
+  dedupePandoc = resourcesDir: ''
+    rm -rf ${resourcesDir}/pandoc
+    mkdir -p ${resourcesDir}/pandoc/bin
+    ln -s ${lib.getExe pandoc} ${resourcesDir}/pandoc/bin/pandoc
+  '';
+
+  # The kernel loads onnxruntime through OrtGetApiBase, whose C API is
+  # backwards compatible, so the Nix library can replace the bundled one.
+  dedupeOnnxruntime = resourcesDir: ''
+    ocrRuntimeDir=${resourcesDir}/stage/ocr/runtime/${ocrTarget}
+    mkdir -p "$ocrRuntimeDir"
+    ortLib=${lib.getLib onnxruntime}/lib/libonnxruntime.${if isDarwin then "dylib" else "so"}
+    test -e "$ortLib" || {
+      echo "onnxruntime library missing: $ortLib"
+      exit 1
+    }
+    ln -sfn "$ortLib" "$ocrRuntimeDir/libonnxruntime.${if isDarwin then "dylib" else "so"}"
+  '';
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "siyuan";
-  version = "3.8.2";
+  version = "3.9.1";
 
   src = fetchFromGitHub {
     owner = "siyuan-note";
     repo = "siyuan";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MzsfeAWApHLDt4+aC9/O+5Dl8OD8p0l+/8tb2ZZyTos=";
+    hash = "sha256-Njpxo+GdcPRWQ1RHsLyXP/+v9Vpc0wQx5B9HS6DaUV0=";
   };
 
   kernel = buildGoModule {
     name = "${finalAttrs.pname}-${finalAttrs.version}-kernel";
     inherit (finalAttrs) src;
     sourceRoot = "${finalAttrs.src.name}/kernel";
-    vendorHash = "sha256-x8saxKDLeZdEbTBjNXnOBU9zkliZXm6D92Mom8CUCbs=";
+    vendorHash = "sha256-Aa4cecTYesII4xPWWwdLzncQ7Apgjd/0hPUAmnzYa1c=";
 
     patches = [
       (replaceVars ./set-pandoc-path.patch {
@@ -66,15 +118,6 @@ stdenv.mkDerivation (finalAttrs: {
       })
     ];
 
-    # this patch makes it so that file permissions are not kept when copying files using the gulu package
-    # this fixes a problem where it was copying files from the store and keeping their permissions
-    # hopefully this doesn't break other functionality
-    modPostBuild = ''
-      chmod +w vendor/github.com/88250/gulu
-      substituteInPlace vendor/github.com/88250/gulu/file.go \
-          --replace-fail "os.Chmod(dest, sourceinfo.Mode())" "os.Chmod(dest, 0644)"
-    '';
-
     # Set flags and tags as per upstream's Dockerfile
     ldflags = [
       "-s"
@@ -83,14 +126,19 @@ stdenv.mkDerivation (finalAttrs: {
     tags = [
       "fts5"
       "sqlcipher"
+    ]
+    ++ lib.optionals isLinux [
+      # The Nix kernel is dynamically linked, so it can load onnxruntime.
+      "ocr_inprocess"
     ];
 
+    # `./...` also builds apigen and harmony, ~180 MiB of unused binaries.
+    subPackages = [ "." ];
+
     env.CGO_ENABLED = "1";
 
-    # Tests are skipped here because many upstream tests make assumptions that
-    # do not hold in the Nix sandbox (system MIME table, missing model.Conf
-    # initialization, missing system fonts, our set-pandoc-path.patch, etc.).
-    # They are run as a separate derivation via passthru.tests.kernel.
+    # Many upstream tests need the system MIME table, fonts or model.Conf;
+    # run them as passthru.tests.kernel instead.
     doCheck = false;
   };
 
@@ -98,10 +146,11 @@ stdenv.mkDerivation (finalAttrs: {
     nodejs
     pnpmConfigHook
     pnpm
+    pnpmBuildHook
     zip
+    python3
   ]
   ++ lib.optionals isLinux [
-    pnpmBuildHook
     makeWrapper
     copyDesktopItems
   ]
@@ -117,46 +166,64 @@ stdenv.mkDerivation (finalAttrs: {
       sourceRoot
       ;
     inherit pnpm;
-    fetcherVersion = 4;
-    hash = "sha256-ACWwXIwuiLp/e+1dwlClzAi8ZC6oEQc3ETFK/WvVnGk=";
+    fetcherVersion = 5;
+    hash = "sha256-fq7ngvFy5WvecaQz6niEgit3YdOootmOnpWPY6axGW4=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/app";
 
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
 
+  # afterPack builds an optional Quick Look extension with swiftc. The package
+  # does not ship it, so skip the Darwin-only Swift build.
+  postPatch = lib.optionalString isDarwin ''
+    substituteInPlace scripts/quicklook.js \
+      --replace-fail \
+        'const compileQuickLook = async (appPath, version, run = execFileSync) => {' \
+        'const compileQuickLook = async (appPath, version, run = execFileSync) => { return; // not shipped'
+  '';
+
   postConfigure = ''
-    # Remove the prebuilt pandoc archives; we provide our own built from the
-    # Nix pandoc binary below, and keep pandoc-resources for the kernel.
+    # Upstream's prebuilt archives are untrusted and get replaced by a symlink.
     rm -f pandoc/pandoc-*.zip
-
-    # Build the current platform's pandoc archive from the Nix pandoc binary so
-    # the electron-builder afterPack hook can extract it. The kernel itself uses
-    # the Nix pandoc directly via set-pandoc-path.patch.
+    mkdir -p pandoc/bin
+    printf 'placeholder: replaced by a store symlink in installPhase\n' > pandoc/bin/pandoc
     (
       cd pandoc
-      mkdir -p .tmp/bin
-      cp ${lib.getExe pandoc} .tmp/bin/pandoc
-      (
-        cd .tmp
-        zip -qr ../${pandocArchive} bin/pandoc
-      )
-      rm -rf .tmp
+      zip -qr ${pandocArchive} bin/pandoc
     )
+    rm -rf pandoc/bin
 
-    # link kernel into the correct starting place so that electron-builder can copy it to it's final location
+    # Where electron-builder looks for the kernel.
     mkdir kernel-${platformId}
     ln -s ${finalAttrs.kernel}/bin/kernel kernel-${platformId}/SiYuan-Kernel
 
-    cp -r ${electron.dist} electron-dist
-    chmod -R u+w electron-dist
+    # The app build recreates electron-dist, so keep the runtime elsewhere.
+    cp -r ${electron.dist} electron-runtime
+    chmod -R u+w electron-runtime
+
+    # prepare-ocr.py locates its manifest and staging directory relative to
+    # the repository root, and expects a writable tree. Mirror the parts it
+    # needs, run it here, and make the hook a no-op.
+    mkdir -p ocr-layout/scripts
+    cp ${finalAttrs.src}/scripts/prepare-ocr.py ocr-layout/scripts/
+    cp ${./ocr-assets.json} ocr-layout/scripts/ocr-assets.json
+    ln -s "$PWD" ocr-layout/app
+
+    ${ocrModelCopies}
+    python3 ocr-layout/scripts/prepare-ocr.py
+
+    cat > scripts/beforePack.js <<'OCR_EOF'
+    // OCR resources were staged in postConfigure.
+    module.exports = async function beforePack() {};
+    OCR_EOF
   '';
 
   postBuild = ''
     electronBuilderArgs=(
       --dir
       --config electron-builder-${platformId}.yml
-      -c.electronDist=electron-dist
+      -c.electronDist=electron-runtime
       -c.electronVersion=${electron.version}
       -c.mac.identity=null
     )
@@ -172,6 +239,9 @@ stdenv.mkDerivation (finalAttrs: {
 
     cp -R build/mac*/*.app $out/Applications/SiYuan.app
 
+    ${dedupePandoc "$out/Applications/SiYuan.app/Contents/Resources"}
+    ${dedupeOnnxruntime "$out/Applications/SiYuan.app/Contents/Resources"}
+
     cat > $out/bin/siyuan << EOF
     #!${stdenv.shell}
     exec open -na "$out/Applications/SiYuan.app" --args "\$@"
@@ -183,11 +253,13 @@ stdenv.mkDerivation (finalAttrs: {
 
     cp -r build/*-unpacked/{locales,resources{,.pak}} $out/share/siyuan
 
+    ${dedupePandoc "$out/share/siyuan/resources"}
+    ${dedupeOnnxruntime "$out/share/siyuan/resources"}
+
+    # Relative path arguments resolve against process.cwd().
     makeWrapper ${lib.getExe electron} $out/bin/siyuan \
-        --chdir $out/share/siyuan/resources \
         --add-flags $out/share/siyuan/resources/app \
         --set ELECTRON_FORCE_IS_PACKAGED 1 \
-        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
         --suffix PATH : ${lib.makeBinPath [ xdg-utils ]} \
         --inherit-argv0
 
@@ -209,25 +281,17 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     kernel = finalAttrs.kernel;
 
-    updateScript = nix-update-script {
-      extraArgs = [
-        "--version-regex"
-        "^v(\\d+\\.\\d+\\.\\d+)$"
-        "--subpackage=kernel"
-      ];
-    };
+    # Updates the version, hashes and ocr-assets.json; see update.sh.
+    updateScript = ./update.sh;
 
-    # Upstream kernel tests require model.Conf initialization, system fonts,
-    # pandoc, and other assumptions that do not hold in the Nix sandbox during
-    # the main build. Run them as a separate derivation so the package build
-    # stays reliable while test results remain available via
-    # nix-build -A siyuan.passthru.tests.kernel.
+    # The kernel tests do not pass in the sandbox; keep them runnable
+    # separately.
     tests.kernel = finalAttrs.kernel.overrideAttrs {
       pname = "${finalAttrs.pname}-kernel-test";
       doCheck = true;
       checkPhase = ''
         runHook preCheck
-        go test -vet=off -tags=fts5,sqlcipher ./...
+        go test -vet=off -tags=fts5,sqlcipher${lib.optionalString isLinux ",ocr_inprocess"} ./...
         runHook postCheck
       '';
       installPhase = "touch $out";
diff --git a/pkgs/by-name/si/siyuan/set-pandoc-path.patch b/pkgs/by-name/si/siyuan/set-pandoc-path.patch
index 8aa6dd280d1f..4921ba56ca50 100644
--- a/pkgs/by-name/si/siyuan/set-pandoc-path.patch
+++ b/pkgs/by-name/si/siyuan/set-pandoc-path.patch
@@ -1,12 +1,10 @@
-diff --git a/util/pandoc.go b/util/pandoc.go
-index 5dbc58d..5f32644 100644
 --- a/util/pandoc.go
 +++ b/util/pandoc.go
-@@ -125,6 +125,7 @@ func GetPandocRuntime() PandocRuntime {
+@@ -108,6 +108,7 @@ func GetPandocRuntime() PandocRuntime {
  }
  
  func InitPandoc(customPandocBinPath string) {
-+    customPandocBinPath = "@pandoc_path@"
- 	if ContainerStd != Container {
- 		return
- 	}
++	customPandocBinPath = "@pandoc_path@"
+ 	initPandoc(customPandocBinPath, getPandocVer)
+ }
+ 
diff --git a/pkgs/by-name/si/siyuan/update.sh b/pkgs/by-name/si/siyuan/update.sh
new file mode 100755
index 000000000000..03bc48d8967e
--- /dev/null
+++ b/pkgs/by-name/si/siyuan/update.sh
@@ -0,0 +1,52 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl git nix-update
+
+set -euo pipefail
+
+pkg_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
+repo_root="$(realpath "$pkg_dir/../../../..")"
+manifest="$pkg_dir/ocr-assets.json"
+
+read_version() {
+  sed -n 's/^  version = "\(.*\)";$/\1/p' "$pkg_dir/package.nix" | head -1
+}
+
+# Release tags only. This check runs first, so an unchanged package costs one
+# ls-remote.
+latest="$(git ls-remote --tags --refs https://github.com/siyuan-note/siyuan 'v*' \
+  | sed 's#.*refs/tags/v##' \
+  | grep -E '^[0-9]+\.[0-9]+\.[0-9]+$' \
+  | sort -V \
+  | tail -1)"
+current="$(read_version)"
+
+if [ -z "$latest" ]; then
+  echo "could not list the upstream tags" >&2
+  exit 1
+fi
+if [ "$latest" = "$current" ]; then
+  echo "siyuan: already at $current"
+  exit 0
+fi
+
+# Rewrites version, src hash, pnpmDeps and the kernel vendorHash.
+cd "$repo_root"
+nix-update --file . --version-regex '^v(\d+\.\d+\.\d+)$' --subpackage=kernel siyuan
+
+version="$(read_version)"
+if [ -z "$version" ]; then
+  echo "could not read the version from $pkg_dir/package.nix" >&2
+  exit 1
+fi
+
+# Keep ocr-assets.json in sync with the tag.
+url="https://raw.githubusercontent.com/siyuan-note/siyuan/v${version}/scripts/ocr-assets.json"
+tmp="$(mktemp)"
+trap 'rm -f "$tmp"' EXIT
+curl -fsSL "$url" -o "$tmp"
+if cmp -s "$tmp" "$manifest"; then
+  echo "ocr-assets.json: unchanged"
+else
+  cp "$tmp" "$manifest"
+  echo "ocr-assets.json: updated for $version"
+fi
