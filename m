From: "lanovets" <lanovets@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] donsetch: init at 5.7.17
Date: Tue, 22 Dec 2026 11:09:39 +0000
Message-ID: <605953.patch.14a34907ad3d@nixpkgs.nixlore.dev>
In-Reply-To: <605953@nixpkgs.nixlore.dev>
References: <605953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605953/commits/14a34907ad3d7a6b8c253cd5ea548a4ff40dc8b4
X-GitHub-Login: lanovets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (DeepSeek V4.1 Flash)
---
 pkgs/by-name/do/donsetch/package.nix          | 132 ++++++++++++++++++
 .../do/donsetch/pdfium-shared-linux.patch     |  41 ++++++
 2 files changed, 173 insertions(+)
 create mode 100644 pkgs/by-name/do/donsetch/package.nix
 create mode 100644 pkgs/by-name/do/donsetch/pdfium-shared-linux.patch

diff --git a/pkgs/by-name/do/donsetch/package.nix b/pkgs/by-name/do/donsetch/package.nix
new file mode 100644
index 000000000000..06c157ea0f5d
--- /dev/null
+++ b/pkgs/by-name/do/donsetch/package.nix
@@ -0,0 +1,132 @@
+{
+  lib,
+  stdenv,
+  cmake,
+  fetchFromGitHub,
+  fetchurl,
+  git,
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
+  librusty-v8 = fetchurl {
+    name = "librusty_v8_release_${stdenv.hostPlatform.rust.rustcTarget}.a.gz";
+    url = "https://github.com/denoland/rusty_v8/releases/download/v${v8Version}/librusty_v8_release_${stdenv.hostPlatform.rust.rustcTarget}.a.gz";
+    hash = "sha256-xRgrabVTDaF9CGqZ3rWVUJr0OcwmzDYScTCH69dbeJQ=";
+  };
+  v8Bindings = fetchurl {
+    name = "src_binding_release_${stdenv.hostPlatform.rust.rustcTarget}.rs";
+    url = "https://github.com/denoland/rusty_v8/releases/download/v${v8Version}/src_binding_release_${stdenv.hostPlatform.rust.rustcTarget}.rs";
+    hash = "sha256-uYOiFMSugHuzz3M6x38lLCwh8A7DL9FFA23EKdshAh8=";
+  };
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
+  # Nixpkgs pdfium package is a shared library, so let it opt in on Linux.
+  patches = [ ./pdfium-shared-linux.patch ];
+
+  __structuredAttrs = true;
+
+  buildFeatures = [
+    "ocr"
+    "http"
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    git # btls-sys initializes and patches its bundled BoringSSL checkout with git
+    patchelf
+    perl
+    pkg-config
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = [
+    oniguruma
+    onnxruntime
+    openssl
+    pdfium
+    zstd
+  ];
+
+  postPatch = ''
+    mkdir -p vendor/pdfium/lib vendor/onnx
+    ln -s ${lib.getLib pdfium}/lib/libpdfium.so vendor/pdfium/lib/libpdfium.so
+    ln -s ${lib.getLib onnxruntime}/lib/libonnxruntime.so vendor/onnx/libonnxruntime.so
+  '';
+
+  preBuild = ''
+    export DONSETCH_PDFIUM_DIR="$PWD/vendor/pdfium"
+  '';
+
+  postInstall = ''
+    ln -s ${lib.getLib onnxruntime}/lib/libonnxruntime.so $out/bin/libonnxruntime.so
+    rm -f $out/lib/libonnxruntime.so
+    rmdir --ignore-fail-on-non-empty $out/lib
+    patchelf --add-rpath "${
+      lib.makeLibraryPath [
+        pdfium
+        stdenv.cc.cc.lib
+        oniguruma
+        openssl
+        zstd
+      ]
+    }" $out/bin/donsetch
+  '';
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
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryNativeCode
+    ];
+  };
+})
diff --git a/pkgs/by-name/do/donsetch/pdfium-shared-linux.patch b/pkgs/by-name/do/donsetch/pdfium-shared-linux.patch
new file mode 100644
index 000000000000..f30656f44f32
--- /dev/null
+++ b/pkgs/by-name/do/donsetch/pdfium-shared-linux.patch
@@ -0,0 +1,41 @@
+--- a/build.rs
++++ b/build.rs
+@@ -111,7 +111,8 @@
+     // bblanchon/pdfium-binaries. Linux/macOS use static archives from
+     // kognitos/pdfium-static. Android's bionic libc cannot link the
+     // glibc-targeted static archives (issue #16).
+-    let is_shared = is_windows || is_android;
++    let is_shared =
++        is_windows || is_android || (os == "linux" && env::var_os("DONSETCH_PDFIUM_SHARED").is_some());
+ 
+     // Windows: pdfium.lib is an import library for pdfium.dll.
+     // Android: libpdfium.so is a shared library.
+@@ -261,7 +262,7 @@
+     // is preferred; `ld.lld` from PATH is the fallback when it is at least that new.
+     // Both are handed to the compiler driver (`-fuse-ld=lld` plus `-B` for where
+     // the driver finds `ld.lld`), so an older `ld.lld` earlier in PATH cannot win.
+-    if os == "linux" || os == "android" {
++    if (os == "linux" || os == "android") && !is_shared {
+         match crel_capable_lld() {
+             Some(dir) => {
+                 println!("cargo:rustc-link-arg=-fuse-ld=lld");
+@@ -391,11 +392,14 @@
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
