From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdfium: 8110 -> 8218
Date: Tue, 15 Dec 2026 04:43:32 +0000
Message-ID: <602631.patch.41ddc8c01fbe@nixpkgs.nixlore.dev>
In-Reply-To: <602631@nixpkgs.nixlore.dev>
References: <602631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602631/commits/41ddc8c01fbeadf92e315f98acd818baad8289c4
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PDFium now requires Rust at configure time and defaults to the Rust PNG
codec. Build the codec as a static library with nixpkgs' Rust standard
library.

Use LLD on Linux to simplify the build.

Assisted-by: Codex, GPT-6.3-Astra medium
---
 .../pd/pdfium/clang-pre-23-compat.patch       | 16 ++----
 .../pd/pdfium/clang-pre-24-compat.patch       | 18 +++++++
 pkgs/by-name/pd/pdfium/package.nix            | 50 ++++++++++++++-----
 .../pd/pdfium/pkg-config-non-linux.patch      | 31 ++++++++----
 .../pd/pdfium/png-codec-staticlib.patch       | 29 +++++++++++
 pkgs/by-name/pd/pdfium/sources.json           | 18 ++++---
 .../pd/pdfium/thin-archive-no-lld.patch       | 12 -----
 pkgs/by-name/pd/pdfium/update.sh              | 10 +++-
 pkgs/by-name/pd/pdfium/use-system-lcms2.patch |  5 +-
 9 files changed, 134 insertions(+), 55 deletions(-)
 create mode 100644 pkgs/by-name/pd/pdfium/clang-pre-24-compat.patch
 create mode 100644 pkgs/by-name/pd/pdfium/png-codec-staticlib.patch
 delete mode 100644 pkgs/by-name/pd/pdfium/thin-archive-no-lld.patch

diff --git a/pkgs/by-name/pd/pdfium/clang-pre-23-compat.patch b/pkgs/by-name/pd/pdfium/clang-pre-23-compat.patch
index f65389807e03..174ce25c7eb3 100644
--- a/pkgs/by-name/pd/pdfium/clang-pre-23-compat.patch
+++ b/pkgs/by-name/pd/pdfium/clang-pre-23-compat.patch
@@ -1,21 +1,15 @@
 --- a/build/config/compiler/BUILD.gn
 +++ b/build/config/compiler/BUILD.gn
-@@ -589,13 +589,5 @@
+@@ -593,8 +593,5 @@
      # Flags for diagnostics.
      cflags += [ "-fcolor-diagnostics" ]
 -    if (!is_wasm) {
--      if (!is_win) {
--        cflags += [ "-fdiagnostics-show-inlining-chain" ]
--      } else {
--        # Combine after https://github.com/llvm/llvm-project/pull/192241
--        cflags += [ "/clang:-fdiagnostics-show-inlining-chain" ]
--      }
+-      cflags += [ "-fdiagnostics-show-inlining-chain" ]
 -    }
      if (diagnostics_print_source_range_info && !is_win) {
        cflags += [ "-fdiagnostics-print-source-range-info" ]
      }
-@@ -613,12 +613,6 @@
-       ]
+@@ -626,11 +623,4 @@
      }
 
 -    # The performance improvement does not seem worth the risk. See
@@ -24,12 +18,12 @@
 -    if (!is_wasm) {
 -      cflags += [ "-fno-lifetime-dse" ]
 -    }
-
+-
      # TODO(hans): Remove this once Clang generates better optimized debug info
      # by default. https://crbug.com/765793
 --- a/build/config/sanitizers/sanitizers.gni
 +++ b/build/config/sanitizers/sanitizers.gni
-@@ -543,14 +543,7 @@
+@@ -524,14 +524,7 @@
        cflags = [
          "-fsanitize=${invoker.sanitizer}",
          "-fsanitize-trap=${invoker.sanitizer}",
diff --git a/pkgs/by-name/pd/pdfium/clang-pre-24-compat.patch b/pkgs/by-name/pd/pdfium/clang-pre-24-compat.patch
new file mode 100644
index 000000000000..02268561f1a4
--- /dev/null
+++ b/pkgs/by-name/pd/pdfium/clang-pre-24-compat.patch
@@ -0,0 +1,18 @@
+--- a/build/config/compiler/BUILD.gn
++++ b/build/config/compiler/BUILD.gn
+@@ -676,15 +676,6 @@
+     if (is_linux && use_lld && current_cpu != "arm" && current_cpu != "s390x") {
+       cflags += [ "-Wa,--crel,--allow-experimental-crel" ]
+     }
+-
+-    # TODO(crbug.com/587906184): Remove once issues are resolved.
+-    if (!is_wasm) {
+-      if (is_win) {
+-        cflags += [ "/clang:-fno-module-local-hints" ]
+-      } else {
+-        cflags += [ "-fno-module-local-hints" ]
+-      }
+-    }
+   }
+
+   # C23/C++ compiler flags setup.
diff --git a/pkgs/by-name/pd/pdfium/package.nix b/pkgs/by-name/pd/pdfium/package.nix
index edfc93ab34ba..7d30d1a2041d 100644
--- a/pkgs/by-name/pd/pdfium/package.nix
+++ b/pkgs/by-name/pd/pdfium/package.nix
@@ -7,6 +7,7 @@
   pdfium,
   stdenv,
   abseil-cpp,
+  brotli,
   fast-float,
   fetchurl,
   fetchzip,
@@ -21,9 +22,9 @@
   lcms2,
   libhwy,
   libjpeg,
-  libpng,
   libtiff,
   libyuv,
+  linkFarm,
   llvmPackages,
   ninja,
   openjpeg,
@@ -73,6 +74,14 @@ let
       };
     };
 
+    "src/third_party/rust" = {
+      fetcher = "fetchFromGitiles";
+      args = {
+        url = "https://chromium.googlesource.com/chromium/src/third_party/rust";
+        inherit (sources.rust) rev hash;
+      };
+    };
+
     "src/third_party/test_fonts" = {
       fetcher = "fetchFromGitiles";
       args = {
@@ -132,6 +141,11 @@ let
   buildToolStdenv = buildPackages.stdenv;
   clangMajor = builtins.head (lib.splitVersion (lib.getVersion stdenv.cc.cc));
 
+  # -fuse-ld=lld looks for ld.lld even when the linker has a target prefix.
+  lldPath = linkFarm "pdfium-lld" {
+    "ld.lld" = lib.getExe' buildPackages.llvmPackages.bintools "${stdenv.cc.targetPrefix}ld.lld";
+  };
+
   chromiumClang = symlinkJoin {
     name = "chromium-clang-${lib.getVersion stdenv.cc.cc}";
     paths = [
@@ -193,8 +207,6 @@ stdenv.mkDerivation (finalAttrs: {
   doCheck = canRunTests;
 
   patches = [
-    # Drop Clang flags that older nixpkgs Clang does not support.
-    ./clang-pre-23-compat.patch
     # Apply PDFium's floating-point contraction setting to GCC too.
     ./ffp-contract-off-with-gcc.patch
     # Let the wrapped nixpkgs Clang provide its compiler runtime.
@@ -205,8 +217,6 @@ stdenv.mkDerivation (finalAttrs: {
     ./use-system-libjpeg-headers.patch
     # Avoid compiling bundled Little CMS when using the system library.
     ./use-system-lcms2.patch
-    # Keep thin archives linkable when Linux Clang builds use the system linker.
-    ./thin-archive-no-lld.patch
     # Fix Chromium's Linux unbundle cross toolchain on nixpkgs.
     ./cross-compile.patch
     # Use the full GNU target triple expected by nixpkgs' cross Clang wrapper.
@@ -218,7 +228,11 @@ stdenv.mkDerivation (finalAttrs: {
     # Accept the same 1-channel Apple rendering tolerance as PDFium's fuzzy
     # helper for Mac expectation-suffix embedder tests.
     ./darwin-embedder-test-pixel-tolerance.patch
-  ];
+    # Let rustc bundle the PNG codec's standard library.
+    ./png-codec-staticlib.patch
+  ]
+  ++ lib.optional (stdenv.cc.isClang && lib.versionOlder clangMajor "23") ./clang-pre-23-compat.patch
+  ++ lib.optional (stdenv.cc.isClang && lib.versionOlder clangMajor "24") ./clang-pre-24-compat.patch;
 
   nativeBuildInputs = [
     gclient2nix.gclientUnpackHook
@@ -238,6 +252,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     abseil-cpp
+    brotli
     fast-float
     freetype
     glib
@@ -246,7 +261,6 @@ stdenv.mkDerivation (finalAttrs: {
     lcms2
     libhwy
     libjpeg
-    libpng
     libtiff
     libyuv
     openjpeg
@@ -254,7 +268,11 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
   ];
 
-  env = lib.optionalAttrs (stdenv.hostPlatform.isLinux && canRunTests) {
+  env = {
+    # Chromium's GN rules pass unstable -Z flags to rustc.
+    RUSTC_BOOTSTRAP = 1;
+  }
+  // lib.optionalAttrs (stdenv.hostPlatform.isLinux && canRunTests) {
     # Locale-sensitive tests expect glibc locales to be available.
     LOCALE_ARCHIVE = "${glibcLocales}/lib/locale/locale-archive";
   };
@@ -276,6 +294,10 @@ stdenv.mkDerivation (finalAttrs: {
     cp ${./system-abseil-cpp.gn} third_party/abseil-cpp/BUILD.gn
     ln -s ${lib.getDev abseil-cpp}/include/absl third_party/abseil-cpp/absl
 
+    mkdir -p third_party/brotli
+    substitute build/linux/unbundle/brotli.gn third_party/brotli/BUILD.gn \
+      --replace-fail 'root_path = "include"' 'root_path = "src/c/include"'
+
     mkdir -p third_party/fast_float/src
     ln -s ${lib.getDev fast-float}/include third_party/fast_float/src/include
 
@@ -350,6 +372,11 @@ stdenv.mkDerivation (finalAttrs: {
     "use_custom_libcxx=false"
     "use_custom_libcxx_for_host=false"
 
+    # PDFium requires Rust at configure time, even without tests.
+    "enable_rust=true"
+    "rust_sysroot_absolute=\"${pkgsBuildBuild.rustc}\""
+    "rustc_version=\"${pkgsBuildBuild.rustc.version}\""
+
     # Nixpkgs GCC and Clang emit diagnostics that Chromium's own toolchain does
     # not, so do not promote warnings to errors.
     "treat_warnings_as_errors=false"
@@ -365,7 +392,6 @@ stdenv.mkDerivation (finalAttrs: {
     "use_system_libjpeg=true"
     "use_system_lcms2=true"
     "use_system_libopenjpeg2=true"
-    "use_system_libpng=true"
     "use_system_libtiff=true"
     "use_system_zlib=true"
     "use_system_harfbuzz=true"
@@ -390,9 +416,9 @@ stdenv.mkDerivation (finalAttrs: {
     # Keep the Apple toolchain on the system linker for now.
     "use_lld=false"
   ]
-  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.cc.isClang) [
-    # Wrapped nixpkgs Clang rejects Chromium's -fuse-ld=lld path.
-    "use_lld=false"
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    "use_lld=true"
+    "lld_path=\"${lldPath}\""
   ]
   ++ lib.optionals stdenv.cc.isClang [
     # Chromium's raw-ptr/find-bad-constructs/unsafe-buffers plugins are built
diff --git a/pkgs/by-name/pd/pdfium/pkg-config-non-linux.patch b/pkgs/by-name/pd/pdfium/pkg-config-non-linux.patch
index bfe1cb321bd6..716bd11541db 100644
--- a/pkgs/by-name/pd/pdfium/pkg-config-non-linux.patch
+++ b/pkgs/by-name/pd/pdfium/pkg-config-non-linux.patch
@@ -1,18 +1,31 @@
 --- a/build/config/linux/pkg-config.py
 +++ b/build/config/linux/pkg-config.py
-@@ -143,15 +143,5 @@
+@@ -144,28 +144,4 @@
      (options, args) = parser.parse_args()
 
--    # If this is run on non-Linux platforms, just return nothing and indicate
--    # success. This allows us to "kind of emulate" a Linux build from other
--    # platforms.
 -    if "linux" not in sys.platform:
--        if options.dridriverdir or options.libdir:
--            sys.stdout.write("")
+-        if (
+-            sys.platform == 'darwin'
+-            and options.sysroot
+-            and shutil.which(options.pkg_config)
+-        ):
+-            # Cross-compiling for Linux from macOS: query the sysroot's .pc
+-            # files with the host's pkg-config. Make sure that only the
+-            # sysroot's .pc files are used, and that the usual Linux system
+-            # directories (instead of host-specific ones, e.g. the macOS SDK)
+-            # are filtered out, like pkg-config on Linux does.
+-            os.environ.pop('PKG_CONFIG_PATH', None)
+-            os.environ.pop('PKG_CONFIG_SYSROOT_DIR', None)
+-            os.environ['PKG_CONFIG_SYSTEM_INCLUDE_PATH'] = '/usr/include'
+-            os.environ['PKG_CONFIG_SYSTEM_LIBRARY_PATH'] = '/usr/lib:/lib'
+-        else:
+-            # Otherwise, just return nothing and indicate success. This allows
+-            # us to "kind of emulate" a Linux build from other platforms.
+-            if options.dridriverdir or options.libdir:
+-                sys.stdout.write("")
+-                return 0
+-            print("[[],[],[],[],[]]")
 -            return 0
--        print("[[],[],[],[],[]]")
--        return 0
 -
      # Make a list of regular expressions to strip out.
      strip_out = []
-     if options.strip_out != None:
diff --git a/pkgs/by-name/pd/pdfium/png-codec-staticlib.patch b/pkgs/by-name/pd/pdfium/png-codec-staticlib.patch
new file mode 100644
index 000000000000..2591c7aebcd6
--- /dev/null
+++ b/pkgs/by-name/pd/pdfium/png-codec-staticlib.patch
@@ -0,0 +1,29 @@
+Build the PNG codec as a staticlib so rustc bundles the matching standard
+library. The no_std setting skips Chromium explicit runtime dependencies in GN,
+not Rust std.
+
+--- a/build/rust/cargo_crate.gni
++++ b/build/rust/cargo_crate.gni
+@@ -644,4 +644,5 @@
+ set_defaults("cargo_crate") {
++  no_std = true
+   library_configs = default_compiler_configs
+   executable_configs = default_executable_configs
+   proc_macro_configs = default_rust_proc_macro_configs
+--- a/testing/png_codec/BUILD.gn
++++ b/testing/png_codec/BUILD.gn
+@@ -8,7 +8,11 @@
+ if (pdf_enable_rust_png) {
+-  import("//build/rust/rust_static_library.gni")
++  import("//build/rust/gni_impl/rust_target.gni")
+-
++
+-  rust_static_library("png_codec_rust_ffi") {
++  rust_target("png_codec_rust_ffi") {
++    target_type = "static_library"
++    library_configs = default_compiler_configs
++    no_std = true
++    no_allocator_crate = true
+     testonly = true
+     crate_name = "png_codec_rust_ffi"
+     sources = [ "png_codec_rust_ffi.rs" ]
diff --git a/pkgs/by-name/pd/pdfium/sources.json b/pkgs/by-name/pd/pdfium/sources.json
index be19e77c1ad8..77b277756612 100644
--- a/pkgs/by-name/pd/pdfium/sources.json
+++ b/pkgs/by-name/pd/pdfium/sources.json
@@ -1,19 +1,19 @@
 {
   "version": {
-    "major": 158,
+    "major": 161,
     "minor": 0,
-    "build": 8110,
-    "patch": 1
+    "build": 8218,
+    "patch": 2
   },
   "pdfium": {
-    "hash": "sha256-PMU7tXIJJs1WXZLw8yP4Qz0tPT+N8IjIxIIWqzub5dQ="
+    "hash": "sha256-7JB+EUtWQ9nZF48SIc9nNztOORYz1uY0/MpW/+Y0QhI="
   },
   "build": {
-    "rev": "ebdaeefa62db7c40f27cacb0eb034db3a5cdb849",
-    "hash": "sha256-y5OihZ42g75TGGWNdc5L2p3WqzmYm37qMBO6zIS/I3E="
+    "rev": "25b83e4e27227b1121cf83fd1cd89a7c81a59afd",
+    "hash": "sha256-fbhbBXCIkdZtwfMe06SaYDhb6U1yYNpdvWMw/qPmLGg="
   },
   "chromiumBuildtools": {
-    "hash": "sha256-Vtow8uVdeSMUVlV2o6bXrzHutzDEiGu0a3mTunw1reE="
+    "hash": "sha256-HOGhht9l9bw5UzdaSZuD0dUmqYYhkXGwv+zGARcPlJE="
   },
   "dragonbox": {
     "rev": "beeeef91cf6fef89a4d4ba5e95d47ca64ccb3a44",
@@ -22,6 +22,10 @@
   "generateShimHeaders": {
     "hash": "sha256-/ViuvxJjjJ4gixjoGu6GXxKX8iXSZuy3BL+Yi0GLVDQ="
   },
+  "rust": {
+    "rev": "aee3445062d8cf2b53941d0ee7eb14fcab91e5b1",
+    "hash": "sha256-ff3F07Wl3PYSsCMqjQSy35v/IQ9EM+foTB5v4o1h7A8="
+  },
   "testFonts": {
     "rev": "7f51783942943e965cd56facf786544ccfc07713",
     "hash": "sha256-gBnAOW/X2R13AP9507uPsvQ4A2ZUPbvzFcg3Neu3DT8=",
diff --git a/pkgs/by-name/pd/pdfium/thin-archive-no-lld.patch b/pkgs/by-name/pd/pdfium/thin-archive-no-lld.patch
deleted file mode 100644
index 841f59bcfb1a..000000000000
--- a/pkgs/by-name/pd/pdfium/thin-archive-no-lld.patch
+++ /dev/null
@@ -1,12 +0,0 @@
---- a/build/config/compiler/BUILD.gn
-+++ b/build/config/compiler/BUILD.gn
-@@ -2349,8 +2349,8 @@
- # 2. Remove the thin_archive config, so that the .a file actually contains all
- #    .o files, instead of just references to .o files in the build directoy
- config("thin_archive") {
--  if ((is_apple && use_lld) || (is_linux && !is_clang) || current_os == "aix" ||
-+  if ((is_apple && use_lld) || (is_linux && (!is_clang || !use_lld)) || current_os == "aix" ||
-       current_os == "zos") {
-     # The macOS and iOS linker ld64.ldd doesn't support thin archive without
-     # symbol table, gcc on linux also throws the error `archive has no index`.
-     # AIX does support -s option, not -S option.
diff --git a/pkgs/by-name/pd/pdfium/update.sh b/pkgs/by-name/pd/pdfium/update.sh
index 0feff08e99b6..b86ab5b3fe91 100755
--- a/pkgs/by-name/pd/pdfium/update.sh
+++ b/pkgs/by-name/pd/pdfium/update.sh
@@ -73,9 +73,10 @@ pdfium_src=$(jq -er '.storePath' <<< "$pdfium_prefetch")
 deps_file="$pdfium_src/DEPS"
 build_rev=$(extract_deps_rev "$deps_file" build_revision)
 dragonbox_rev=$(extract_deps_rev "$deps_file" dragonbox_revision)
+rust_rev=$(extract_deps_rev "$deps_file" rust_revision)
 test_fonts_rev=$(extract_deps_rev "$deps_file" test_fonts_revision)
 
-for dep_var in build_rev dragonbox_rev test_fonts_rev; do
+for dep_var in build_rev dragonbox_rev rust_rev test_fonts_rev; do
   if [[ -z ${!dep_var} ]]; then
     echo "failed to extract $dep_var from $deps_file" >&2
     exit 1
@@ -102,6 +103,7 @@ build_hash=$(prefetch_archive_hash "${chromium_git_url}/chromium/src/build.git/+
 chromium_buildtools_hash=$(prefetch_archive_hash "${chromium_git_url}/chromium/src/+archive/refs/branch-heads/${target_version}/buildtools.tar.gz")
 dragonbox_hash=$(prefetch_archive_hash "${chromium_git_url}/external/github.com/jk-jeon/dragonbox/+archive/${dragonbox_rev}.tar.gz")
 generate_shim_headers_hash=$(prefetch_subdir_archive_hash "${chromium_git_url}/chromium/src/+archive/refs/branch-heads/${target_version}/tools/generate_shim_headers.tar.gz")
+rust_hash=$(prefetch_archive_hash "${chromium_git_url}/chromium/src/third_party/rust/+archive/${rust_rev}.tar.gz")
 test_fonts_hash=$(prefetch_archive_hash "${chromium_git_url}/chromium/src/third_party/test_fonts/+archive/${test_fonts_rev}.tar.gz")
 test_fonts_bundle_object=$(
   curl -sSfL "${chromium_git_url}/chromium/src/third_party/test_fonts/+/${test_fonts_rev}/test_fonts.tar.gz.sha1?format=TEXT" \
@@ -132,6 +134,8 @@ jq -n \
   --arg dragonbox_rev "$dragonbox_rev" \
   --arg dragonbox_hash "$dragonbox_hash" \
   --arg generate_shim_headers_hash "$generate_shim_headers_hash" \
+  --arg rust_rev "$rust_rev" \
+  --arg rust_hash "$rust_hash" \
   --arg test_fonts_rev "$test_fonts_rev" \
   --arg test_fonts_hash "$test_fonts_hash" \
   --arg test_fonts_bundle_object "$test_fonts_bundle_object" \
@@ -154,6 +158,10 @@ jq -n \
       hash: $dragonbox_hash
     },
     generateShimHeaders: { hash: $generate_shim_headers_hash },
+    rust: {
+      rev: $rust_rev,
+      hash: $rust_hash
+    },
     testFonts: {
       rev: $test_fonts_rev,
       hash: $test_fonts_hash,
diff --git a/pkgs/by-name/pd/pdfium/use-system-lcms2.patch b/pkgs/by-name/pd/pdfium/use-system-lcms2.patch
index b6befe87f6b4..b1287c6876a9 100644
--- a/pkgs/by-name/pd/pdfium/use-system-lcms2.patch
+++ b/pkgs/by-name/pd/pdfium/use-system-lcms2.patch
@@ -1,15 +1,14 @@
 --- a/core/fxcodec/BUILD.gn
 +++ b/core/fxcodec/BUILD.gn
-@@ -129,11 +129,10 @@ source_set("fxcodec") {
-     "../../:pdfium_noshorten_config",
+@@ -130,10 +130,9 @@ source_set("fxcodec") {
    ]
    public_deps = [
 -    "../../third_party:fx_lcms2",
 +    "../../third_party:lcms2",
+     "../../third_party:libopenjpeg2",
      "../fxcrt",
    ]
    deps = [
 -    "../../third_party:lcms2",
-     "../../third_party:libopenjpeg2",
      "../../third_party:zlib",
      "../fxge",
