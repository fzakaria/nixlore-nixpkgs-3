From: "lanovets" <lanovets@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] donsetch: init at 5.7.17
Date: Tue, 22 Dec 2026 11:09:39 +0000
Message-ID: <605953.patch.d1e8dfad5c2b@nixpkgs.nixlore.dev>
In-Reply-To: <605953@nixpkgs.nixlore.dev>
References: <605953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605953/commits/d1e8dfad5c2b5bb0ad4edc0e3a6ef108a5282e57
X-GitHub-Login: lanovets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (DeepSeek V4.1 Flash)
---
 pkgs/by-name/do/donsetch/package.nix         | 161 +++++++++++++++++++
 pkgs/by-name/do/donsetch/pdfium-shared.patch |  69 ++++++++
 2 files changed, 230 insertions(+)
 create mode 100644 pkgs/by-name/do/donsetch/package.nix
 create mode 100644 pkgs/by-name/do/donsetch/pdfium-shared.patch

diff --git a/pkgs/by-name/do/donsetch/package.nix b/pkgs/by-name/do/donsetch/package.nix
new file mode 100644
index 000000000000..214e91d4d9ea
--- /dev/null
+++ b/pkgs/by-name/do/donsetch/package.nix
@@ -0,0 +1,161 @@
+{
+  lib,
+  stdenv,
+  cmake,
+  fetchFromGitHub,
+  fetchurl,
+  gitMinimal,
+  nix-update-script,
+  oniguruma,
+  onnxruntime,
+  openssl,
+  patchelf,
+  pdfium,
+  perl,
+  pkg-config,
+  rustPlatform,
+  versionCheckHook,
+  zstd,
+}:
+
+let
+  # Pinned by Cargo.lock; V8 is the only prebuilt binary input (the same
+  # release archive other Nixpkgs packages using the v8 crate consume).
+  # nix-update-script only bumps donsetch itself, so sync this pin and its
+  # hashes by hand when upstream updates the v8 crate.
+  v8Version = "158.1.0";
+  v8Hashes = {
+    x86_64-linux = {
+      archive = "sha256-xRgrabVTDaF9CGqZ3rWVUJr0OcwmzDYScTCH69dbeJQ=";
+      bindings = "sha256-uYOiFMSugHuzz3M6x38lLCwh8A7DL9FFA23EKdshAh8=";
+    };
+    aarch64-linux = {
+      archive = "sha256-y6CEKDhcvNf2Lg69R2RqZWVjctbnYjVvchLLDV36++c=";
+      bindings = "sha256-uYOiFMSugHuzz3M6x38lLCwh8A7DL9FFA23EKdshAh8=";
+    };
+    aarch64-darwin = {
+      archive = "sha256-8SLcEKcAftL3Rzw/mavvGNco94sSu8EQ6/MlS9XSGYU=";
+      bindings = "sha256-ncj7gvm8O4FTlvSgpZdVqjYAGS3wYCFn3oAcrSwAdQY=";
+    };
+  };
+  v8HashesFor =
+    v8Hashes.${stdenv.hostPlatform.system}
+      or (throw "donsetch: unsupported platform ${stdenv.hostPlatform.system}");
+  librusty-v8 = fetchurl {
+    name = "librusty_v8_release_${stdenv.hostPlatform.rust.cargoShortTarget}.a.gz";
+    url = "https://github.com/denoland/rusty_v8/releases/download/v${v8Version}/librusty_v8_release_${stdenv.hostPlatform.rust.cargoShortTarget}.a.gz";
+    hash = v8HashesFor.archive;
+  };
+  v8Bindings = fetchurl {
+    name = "src_binding_release_${stdenv.hostPlatform.rust.cargoShortTarget}.rs";
+    url = "https://github.com/denoland/rusty_v8/releases/download/v${v8Version}/src_binding_release_${stdenv.hostPlatform.rust.cargoShortTarget}.rs";
+    hash = v8HashesFor.bindings;
+  };
+  # Upstream ships Linux ARM64 without OCR; macOS keeps OCR via ONNX Runtime.
+  enableOcr = builtins.elem stdenv.hostPlatform.system [
+    "x86_64-linux"
+    "aarch64-darwin"
+  ];
+  sharedLib = stdenv.hostPlatform.extensions.sharedLibrary;
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "donsetch";
+  version = "5.7.17";
+
+  src = fetchFromGitHub {
+    owner = "dondai44423";
+    repo = "donsetch";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-iRtokDj0DNElGu8xh/8R6FsyeroIFYWCxdEnPHw+KdM=";
+  };
+
+  cargoHash = "sha256-70vWHNrOXLiToMFJx5OppdJA5+G0tmMxrpW6NqQMUtg=";
+
+  # Upstream build.rs only supports shared PDFium on Windows/Android; the
+  # Nixpkgs pdfium package is a shared library, so let it opt in on Linux/macOS.
+  patches = [ ./pdfium-shared.patch ];
+
+  __structuredAttrs = true;
+
+  buildFeatures = lib.optional enableOcr "ocr" ++ [ "http" ];
+
+  nativeBuildInputs = [
+    cmake
+    gitMinimal # btls-sys initializes and patches its bundled BoringSSL checkout with git
+    perl
+    pkg-config
+    rustPlatform.bindgenHook
+  ]
+  ++ lib.optional stdenv.hostPlatform.isLinux patchelf;
+
+  buildInputs = [
+    oniguruma
+    openssl
+    pdfium
+    zstd
+  ]
+  ++ lib.optional enableOcr onnxruntime;
+
+  postPatch = ''
+    mkdir -p vendor/pdfium/lib vendor/onnx
+    ln -s ${lib.getLib pdfium}/lib/libpdfium${sharedLib} vendor/pdfium/lib/libpdfium${sharedLib}
+  ''
+  + lib.optionalString enableOcr ''
+    ln -s ${lib.getLib onnxruntime}/lib/libonnxruntime${sharedLib} vendor/onnx/libonnxruntime${sharedLib}
+  '';
+
+  preBuild = ''
+    export DONSETCH_PDFIUM_DIR="$PWD/vendor/pdfium"
+  '';
+
+  postInstall =
+    lib.optionalString enableOcr ''
+      ln -s ${lib.getLib onnxruntime}/lib/libonnxruntime${sharedLib} $out/bin/libonnxruntime${sharedLib}
+      rm -f $out/lib/libonnxruntime${sharedLib}
+      rmdir --ignore-fail-on-non-empty $out/lib
+    ''
+    + lib.optionalString stdenv.hostPlatform.isLinux ''
+      patchelf --add-rpath "${
+        lib.makeLibraryPath [
+          pdfium
+          stdenv.cc.cc.lib
+          oniguruma
+          openssl
+          zstd
+        ]
+      }" $out/bin/donsetch
+    '';
+
+  # Upstream's test suite requires network access and heavyweight OCR/V8 fixtures.
+  doCheck = false;
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  env = {
+    DONSETCH_PDFIUM_SHARED = "1";
+    DONSETCH_PDFIUM_TAG = "nixpkgs-${pdfium.version}";
+    RUSTY_V8_ARCHIVE = librusty-v8;
+    RUSTY_V8_SRC_BINDING_PATH = v8Bindings;
+  };
+
+  meta = {
+    description = "Web fetch, search and crawl for AI agents";
+    homepage = "https://github.com/dondai44423/donsetch";
+    changelog = "https://github.com/dondai44423/donsetch/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ lanovets ];
+    mainProgram = "donsetch";
+    platforms = [
+      "aarch64-darwin"
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryNativeCode
+    ];
+  };
+})
diff --git a/pkgs/by-name/do/donsetch/pdfium-shared.patch b/pkgs/by-name/do/donsetch/pdfium-shared.patch
new file mode 100644
index 000000000000..35d68ebfaa35
--- /dev/null
+++ b/pkgs/by-name/do/donsetch/pdfium-shared.patch
@@ -0,0 +1,69 @@
+--- a/build.rs
++++ b/build.rs
+@@ -111,7 +111,9 @@
+     // bblanchon/pdfium-binaries. Linux/macOS use static archives from
+     // kognitos/pdfium-static. Android's bionic libc cannot link the
+     // glibc-targeted static archives (issue #16).
+-    let is_shared = is_windows || is_android;
++    let is_shared = is_windows
++        || is_android
++        || ((os == "linux" || os == "macos") && env::var_os("DONSETCH_PDFIUM_SHARED").is_some());
+ 
+     // Windows: pdfium.lib is an import library for pdfium.dll.
+     // Android: libpdfium.so is a shared library.
+@@ -119,6 +121,8 @@
+     let pdfium_name = if is_shared {
+         if is_windows {
+             "pdfium.lib"
++        } else if os == "macos" {
++            "libpdfium.dylib"
+         } else {
+             "libpdfium.so"
+         }
+@@ -155,6 +159,8 @@
+         let bindir = vendored.join("bin");
+         let shared_lib = if is_windows {
+             bindir.join("pdfium.dll")
++        } else if os == "macos" {
++            bindir.join("libpdfium.dylib")
+         } else {
+             bindir.join("libpdfium.so")
+         };
+@@ -167,6 +173,8 @@
+                 .expect("cannot find profile dir from OUT_DIR");
+             let dest_name = if is_windows {
+                 "pdfium.dll"
++            } else if os == "macos" {
++                "libpdfium.dylib"
+             } else {
+                 "libpdfium.so"
+             };
+@@ -261,7 +269,7 @@
+     // is preferred; `ld.lld` from PATH is the fallback when it is at least that new.
+     // Both are handed to the compiler driver (`-fuse-ld=lld` plus `-B` for where
+     // the driver finds `ld.lld`), so an older `ld.lld` earlier in PATH cannot win.
+-    if os == "linux" || os == "android" {
++    if (os == "linux" || os == "android") && !is_shared {
+         match crel_capable_lld() {
+             Some(dir) => {
+                 println!("cargo:rustc-link-arg=-fuse-ld=lld");
+@@ -391,11 +399,14 @@
+     );
+ 
+     // PDFium variant string.
+-    let pdfium_tag = if is_shared {
+-        PDFIUM_SHARED_TAG
+-    } else {
+-        PDFIUM_STATIC_TAG
+-    };
++    let pdfium_tag = env::var("DONSETCH_PDFIUM_TAG").unwrap_or_else(|_| {
++        if is_shared {
++            PDFIUM_SHARED_TAG
++        } else {
++            PDFIUM_STATIC_TAG
++        }
++        .to_string()
++    });
+     let pdfium_kind = if is_shared { "shared" } else { "static" };
+     println!("cargo:rustc-env=DONSETCH_PDFIUM={pdfium_kind}, {pdfium_tag}");
+ 
