From: "Sergei Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] julia: devendor network stack dependencies for 1.12+
Date: Fri, 23 Oct 2026 11:07:17 +0000
Message-ID: <577762.patch.1cc3c6c42df5@nixpkgs.nixlore.dev>
In-Reply-To: <577762@nixpkgs.nixlore.dev>
References: <577762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577762/commits/1cc3c6c42df559f52d36f8f40a1b0cc5d30ebf02
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Julia >= 1.12 swapped its vendored TLS stack from mbedtls to OpenSSL,
enabling devendoring of OpenSSL, curl, libgit2, libssh2, nghttp2, and zlib
(and zstd for >= 1.13) via upstream USE_SYSTEM_* make flags.

Key changes:
- Enable USE_SYSTEM_{OPENSSL,LIBSSH2,NGHTTP2,CURL,LIBGIT2,ZLIB}=1 on 1.12+
  and USE_SYSTEM_ZSTD=1 on 1.13+.
- In postInstall, skip removing vendored cert.pem on 1.12+ where
  USE_SYSTEM_LIBGIT2=1 skips staging it.
- Gate the deps/curl.mk perl shebang substitution in postPatch to
  !useSystemNetworkStack (1.11 only), matching the dropped openssl.mk patch.
- Set LD_LIBRARY_PATH on Linux and DYLD_FALLBACK_LIBRARY_PATH on Darwin to
  networkStackLibs during the build so base/Makefile's libwhich bare dlopen
  lookups succeed. Unset the corresponding variable in preInstallCheck so
  it cannot hide missing RUNPATH/LC_RPATH entries.
- Add networkStackLibs to libjulia-internal in postFixup (for versioned
  sonames dlopened by stdlib JLLs). On ELF, also add deduplicated
  compressionLibs (zlib, plus zstd on 1.13+) to libjulia-codegen, libLLVM,
  and libexec/julia/lld; on Darwin, guard install_name_tool -add_rpath
  against duplicates on libjulia-internal.dylib.
- Skip upstream stdlib JLL stub tests asserting exact BinaryBuilder
  pinned version numbers, verified instead via postInstallCheck smoke tests
  (including zstd/zstdmt CLIs on 1.13+).
- Keep preFixup unchanged and attach postInstallCheck conditionally on
  useSystemNetworkStack so julia_110 and julia_111 derivation hashes stay
  identical.
- Drop the 1.13 LLVM zlib/zstd build rpath patch, which is only needed with
  the vendored libraries.

Assisted-by: Antigravity (Gemini 3.8 Flash)
Assisted-by: Antigravity (Gemini Neon)
---
 pkgs/development/compilers/julia/default.nix  |   6 -
 pkgs/development/compilers/julia/generic.nix  | 192 +++++++++++++++---
 .../patches/1.13/0001-llvm-zlib-rpath.patch   |  19 --
 3 files changed, 167 insertions(+), 50 deletions(-)
 delete mode 100644 pkgs/development/compilers/julia/patches/1.13/0001-llvm-zlib-rpath.patch

diff --git a/pkgs/development/compilers/julia/default.nix b/pkgs/development/compilers/julia/default.nix
index 8f1ea7d741cc..144516129c07 100644
--- a/pkgs/development/compilers/julia/default.nix
+++ b/pkgs/development/compilers/julia/default.nix
@@ -143,12 +143,6 @@ in
       (import ./generic.nix {
         version = "1.13.3";
         hash = "sha256-E8TNBnli1sgf6mAIGSW+nimSpCBCicww3uPd2Wks8xs=";
-        patches = [
-          # Upstream only sets CMAKE_BUILD_RPATH on Darwin (JuliaLang/julia#63103).
-          # On Linux in the Nix sandbox, intermediate build tools like llvm-min-tblgen
-          # need build_shlibdir in RPATH to find bundled libz/libzstd during LLVM compilation.
-          ./patches/1.13/0001-llvm-zlib-rpath.patch
-        ];
       })
       (
         if stdenv.cc.isGNU then
diff --git a/pkgs/development/compilers/julia/generic.nix b/pkgs/development/compilers/julia/generic.nix
index 38de79e52f49..c7ad29b5664b 100644
--- a/pkgs/development/compilers/julia/generic.nix
+++ b/pkgs/development/compilers/julia/generic.nix
@@ -16,8 +16,12 @@
   perl,
   gnum4,
   openssl,
+  libgit2,
+  libssh2,
   libxml2,
+  nghttp2,
   zlib,
+  zstd,
   buildPackages,
   darwin,
   unzip,
@@ -26,6 +30,32 @@
 }:
 
 let
+  # Julia >= 1.12 swapped its vendored TLS stack from mbedtls to OpenSSL and
+  # supports the USE_SYSTEM_* build flags to link against system libraries.
+  # Sonames checked against Julia's stdlib JLL stubs (stdlib/*_jll):
+  #   libssl.so.3, libcrypto.so.3, libcurl.so.4, libgit2.so.1.9,
+  #   libssh2.so.1, libnghttp2.so.14, libz.so.1, libzstd.so.1
+  # WARNING: libgit2 uses MAJOR.MINOR for its soname (libgit2.so.1.9); bumping
+  # nixpkgs libgit2 past 1.9 will break LibGit2_jll unless a compatibility
+  # symlink is provided or LibGit2_jll is patched.
+  useSystemNetworkStack = lib.versionAtLeast version "1.12";
+
+  compressionLibs = [
+    zlib
+  ]
+  ++ lib.optionals (lib.versionAtLeast version "1.13") [
+    zstd
+  ];
+
+  networkStackLibs = [
+    openssl
+    curl
+    libgit2
+    libssh2
+    nghttp2
+  ]
+  ++ compressionLibs;
+
   skip_tests = [
     # test flaky on ofborg
     "channels"
@@ -57,10 +87,25 @@ let
   ]
   ++ lib.optionals (lib.versionOlder version "1.12") [
     "compiler/codegen" # older versions' test was in lowercase
+  ]
+  ++ lib.optionals useSystemNetworkStack [
+    # Upstream stdlib JLL stub tests assert exact equality with BinaryBuilder's
+    # pinned versions (e.g. OpenSSL 3.5.8, Zstd 1.5.7). When devendored, system
+    # versions differ. Functional testing is covered by the offline stdlib
+    # suites (LibCURL_jll, Tar, Sockets, etc.) and postInstallCheck smoke tests.
+    "OpenSSL_jll"
+    "LibGit2_jll"
+    "LibSSH2_jll"
+    "nghttp2_jll"
+    "Zlib_jll"
+  ]
+  ++ lib.optionals (useSystemNetworkStack && lib.versionAtLeast version "1.13") [
+    "Zstd_jll"
   ];
 in
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (
+  rec {
   pname = "julia";
 
   inherit version patches;
@@ -82,6 +127,10 @@ stdenv.mkDerivation rec {
     gnum4
     openssl
   ]
+  ++ lib.optionals (useSystemNetworkStack && lib.versionAtLeast version "1.13") [
+    # base/Makefile symlinks the zstd CLI into libexec/julia for Pkg to use
+    zstd.bin
+  ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     curl
     darwin.DarwinTools
@@ -96,6 +145,16 @@ stdenv.mkDerivation rec {
   ]
   ++ lib.optionals (lib.versionAtLeast version "1.11") [
     cacert
+  ]
+  ++ lib.optionals useSystemNetworkStack [
+    openssl
+    curl
+    libgit2
+    libssh2
+    nghttp2
+  ]
+  ++ lib.optionals (lib.versionAtLeast version "1.13") [
+    zstd
   ];
 
   dontUseCmakeConfigure = true;
@@ -103,7 +162,7 @@ stdenv.mkDerivation rec {
   postPatch = ''
     patchShebangs .
   ''
-  + lib.optionalString (lib.versionAtLeast version "1.11") ''
+  + lib.optionalString (lib.versionAtLeast version "1.11" && !useSystemNetworkStack) ''
     substituteInPlace deps/curl.mk \
       --replace-fail 'jxf $(notdir $<)' \
                      'jxf $(notdir $<) && sed -i "s|/usr/bin/env perl|${lib.getExe buildPackages.perl}|" curl-$(CURL_VER)/scripts/cd2nroff'
@@ -111,11 +170,6 @@ stdenv.mkDerivation rec {
   + lib.optionalString (lib.versionOlder version "1.12") ''
     substituteInPlace deps/tools/common.mk \
       --replace-fail "CMAKE_COMMON := " "CMAKE_COMMON := ${lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.10"} "
-  ''
-  + lib.optionalString (lib.versionAtLeast version "1.12") ''
-    substituteInPlace deps/openssl.mk \
-      --replace-fail 'cd $(dir $<) && $(TAR) -zxf $<' \
-                     'cd $(dir $<) && $(TAR) -zxf $< && sed -i "s|/usr/bin/env perl|${lib.getExe buildPackages.perl}|" openssl-$(OPENSSL_VER)/Configure'
   '';
 
   preBuild = lib.optionalString (lib.versionAtLeast version "1.11") ''
@@ -123,6 +177,23 @@ stdenv.mkDerivation rec {
     export TERMINFO="${ncurses.out}/share/terminfo/";
   '';
 
+  env =
+    (lib.optionalAttrs (lib.versionOlder version "1.11" || stdenv.hostPlatform.isAarch64) {
+      NIX_CFLAGS_COMPILE = toString [
+        "-Wno-error=implicit-function-declaration"
+        "-Wno-error=incompatible-pointer-types"
+      ];
+    })
+    // (lib.optionalAttrs useSystemNetworkStack (
+      # `base/Makefile` locates system libraries with Julia's `libwhich`
+      # helper, which resolves them via a bare dlopen(). Point the dynamic
+      # loader at `networkStackLibs` during the build.
+      if stdenv.hostPlatform.isDarwin then
+        { DYLD_FALLBACK_LIBRARY_PATH = lib.makeLibraryPath networkStackLibs; }
+      else
+        { LD_LIBRARY_PATH = lib.makeLibraryPath networkStackLibs; }
+    ));
+
   makeFlags = [
     "prefix=$(out)"
     "USE_BINARYBUILDER=0"
@@ -137,25 +208,77 @@ stdenv.mkDerivation rec {
   ]
   ++ lib.optionals stdenv.hostPlatform.isAarch64 [
     "JULIA_CPU_TARGET=generic;cortex-a57;thunderx2t99;carmel,clone_all;apple-m1,base(3);neoverse-512tvb,base(3)"
+  ]
+  ++ lib.optionals useSystemNetworkStack [
+    "USE_SYSTEM_OPENSSL=1"
+    "USE_SYSTEM_LIBSSH2=1"
+    "USE_SYSTEM_NGHTTP2=1"
+    "USE_SYSTEM_CURL=1"
+    "USE_SYSTEM_LIBGIT2=1"
+    "USE_SYSTEM_ZLIB=1"
+  ]
+  ++ lib.optionals (useSystemNetworkStack && lib.versionAtLeast version "1.13") [
+    "USE_SYSTEM_ZSTD=1"
   ];
 
   postInstall = ''
-    rm $out/share/julia/cert.pem
+    ${lib.optionalString (!useSystemNetworkStack) "rm $out/share/julia/cert.pem"}
     ln -s ${cacert}/etc/ssl/certs/ca-bundle.crt $out/share/julia/cert.pem
   '';
 
   # remove forbidden reference to $TMPDIR
   preFixup = lib.optionalString stdenv.hostPlatform.isElf ''
-    for file in libcurl.so libgmpxx.so libmpfr.so; do
+    for file in ${lib.optionalString (!useSystemNetworkStack) "libcurl.so "}libgmpxx.so libmpfr.so; do
       patchelf --shrink-rpath --allowed-rpath-prefixes ${builtins.storeDir} "$out/lib/julia/$file"
     done
   '';
 
   # Code signing is done as part of the build process, but that
   # doesn't quite work so we re-sign it here.
-  postFixup = lib.optionalString (stdenv.hostPlatform.isDarwin) ''
-    codesign -s - --force --entitlements ./contrib/mac/app/Entitlements.plist $out/bin/julia
-  '';
+  postFixup =
+    lib.optionalString stdenv.hostPlatform.isDarwin ''
+      codesign -s - --force --entitlements ./contrib/mac/app/Entitlements.plist $out/bin/julia
+    ''
+    + lib.optionalString useSystemNetworkStack ''
+      # Julia's installer symlinks most system libraries into lib/julia under
+      # their unversioned names (libssl.so etc.), and zlib and zstd not at all,
+      # but the stdlib JLL stubs dlopen their exact sonames (libssl.so.3 etc.),
+      # which can only be resolved through the library search path of the
+      # caller (libjulia-internal). On ELF, libjulia-codegen, libLLVM, and lld
+      # also depend directly on system zlib (and zstd on 1.13+), but Julia's
+      # installer resets their RUNPATH to point only to lib/julia. Because
+      # patchelf --shrink-rpath in the fixup phase would drop non-NEEDED
+      # rpaths, add them here in postFixup.
+      ${lib.optionalString stdenv.hostPlatform.isElf ''
+        patchelf --add-rpath "${lib.makeLibraryPath networkStackLibs}" "$out/lib/julia/libjulia-internal.so"
+        for target in "$out/lib/julia/libjulia-codegen.so" "$out/lib/julia/libLLVM.so" "$out/libexec/julia/lld"; do
+          if [ -e "$target" ]; then
+            existing=$(patchelf --print-rpath "$target")
+            for dir in ${lib.concatMapStringsSep " " (p: ''"${lib.getLib p}/lib"'') compressionLibs}; do
+              case ":$existing:" in
+                *":$dir:"*) ;;
+                *)
+                  patchelf --add-rpath "$dir" "$target"
+                  existing="$existing:$dir"
+                  ;;
+              esac
+            done
+          fi
+        done
+      ''}
+      ${lib.optionalString stdenv.hostPlatform.isDarwin ''
+        target="$out/lib/julia/libjulia-internal.dylib"
+        if [ -e "$target" ]; then
+          existing=$(otool -l "$target" | awk '/cmd LC_RPATH/{getline; getline; print $2}')
+          for dir in ${lib.concatMapStringsSep " " (p: ''"${lib.getLib p}/lib"'') networkStackLibs}; do
+            if ! printf '%s\n' "$existing" | grep -Fxq "$dir"; then
+              install_name_tool -add_rpath "$dir" "$target"
+            fi
+          done
+          codesign -s - --force "$target"
+        fi
+      ''}
+    '';
 
   # tests are flaky for aarch64-linux on hydra
   # some tests not working on aarch64-darwin for unrelated reasons
@@ -163,12 +286,18 @@ stdenv.mkDerivation rec {
     stdenv.hostPlatform.isLinux
     && (lib.versionAtLeast version "1.10" || !stdenv.hostPlatform.isAarch64);
 
-  preInstallCheck = ''
-    export JULIA_TEST_USE_MULTIPLE_WORKERS="true"
-    # Some tests require read/write access to $HOME.
-    # And $HOME cannot be equal to $TMPDIR as it causes test failures
-    export HOME=$(mktemp -d)
-  '';
+  preInstallCheck =
+    lib.optionalString useSystemNetworkStack ''
+      # Set in env for the build only. Leaving it set would hide missing
+      # RUNPATH entries from the checks below.
+      unset ${if stdenv.hostPlatform.isDarwin then "DYLD_FALLBACK_LIBRARY_PATH" else "LD_LIBRARY_PATH"}
+    ''
+    + ''
+      export JULIA_TEST_USE_MULTIPLE_WORKERS="true"
+      # Some tests require read/write access to $HOME.
+      # And $HOME cannot be equal to $TMPDIR as it causes test failures
+      export HOME=$(mktemp -d)
+    '';
 
   installCheckPhase = ''
     runHook preInstallCheck
@@ -186,13 +315,6 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  env = lib.optionalAttrs (lib.versionOlder version "1.11" || stdenv.hostPlatform.isAarch64) {
-    NIX_CFLAGS_COMPILE = toString [
-      "-Wno-error=implicit-function-declaration"
-      "-Wno-error=incompatible-pointer-types"
-    ];
-  };
-
   meta = {
     description = "High-level performance-oriented dynamical language for technical computing";
     mainProgram = "julia";
@@ -211,3 +333,23 @@ stdenv.mkDerivation rec {
     ];
   };
 }
+// lib.optionalAttrs useSystemNetworkStack {
+  postInstallCheck = ''
+    # Smoke-test that devendored stdlib JLL stubs can be loaded and dlopened
+    $out/bin/julia --startup-file=no -e '
+      using OpenSSL_jll, LibCURL_jll, LibGit2_jll, LibSSH2_jll, nghttp2_jll, Zlib_jll
+      ${lib.optionalString (lib.versionAtLeast version "1.13") "using Zstd_jll"}
+    '
+    if [ -f "$out/libexec/julia/lld" ]; then
+      "$out/libexec/julia/lld" -flavor gnu --version
+    fi
+    if [ -f "$out/libexec/julia/dsymutil" ]; then
+      "$out/libexec/julia/dsymutil" --version
+    fi
+    ${lib.optionalString (lib.versionAtLeast version "1.13") ''
+      "$out/libexec/julia/zstd" --version
+      "$out/libexec/julia/zstdmt" --version
+    ''}
+  '';
+}
+)
diff --git a/pkgs/development/compilers/julia/patches/1.13/0001-llvm-zlib-rpath.patch b/pkgs/development/compilers/julia/patches/1.13/0001-llvm-zlib-rpath.patch
deleted file mode 100644
index bb7eb3a4c6d4..000000000000
--- a/pkgs/development/compilers/julia/patches/1.13/0001-llvm-zlib-rpath.patch
+++ /dev/null
@@ -1,19 +0,0 @@
-From: Sergei Volkov <taranarmo@gmail.com>
-Subject: [PATCH] llvm: add zlib and zstd build rpath
-
-When building LLVM as part of Julia source build, intermediate build tools
-like llvm-min-tblgen dynamically link against zlib/zstd located in build_shlibdir.
-Upstream (JuliaLang/julia#63103) added CMAKE_BUILD_RPATH only for Darwin,
-so on Linux in the Nix build sandbox these tools fail to load libz.so.1 unless
-build_shlibdir is also added to CMAKE_BUILD_RPATH.
-
---- a/deps/llvm.mk
-+++ b/deps/llvm.mk
-@@ -108,6 +108,7 @@ LLVM_CMAKE += -DLLVM_EXPERIMENTAL_TARGETS_TO_BUILD:STRING="$(LLVM_EXPERIMENTAL_T
- LLVM_CMAKE += -DLLVM_ENABLE_LIBXML2=OFF -DLLVM_HOST_TRIPLE="$(or $(XC_HOST),$(BUILD_MACHINE))"
- LLVM_CMAKE += -DLLVM_ENABLE_ZLIB=FORCE_ON -DZLIB_ROOT="$(build_prefix)"
- LLVM_CMAKE += -DLLVM_ENABLE_ZSTD=FORCE_ON -DZSTD_ROOT="$(build_prefix)"
-+LLVM_CMAKE += -DCMAKE_BUILD_RPATH="$(build_shlibdir)"
- ifeq ($(USE_POLLY_ACC),1)
- LLVM_CMAKE += -DPOLLY_ENABLE_GPGPU_CODEGEN=ON
- endif
