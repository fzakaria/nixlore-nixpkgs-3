From: "Sergei Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] julia: devendor network stack dependencies for 1.12+
Date: Fri, 23 Oct 2026 11:07:17 +0000
Message-ID: <577762.patch.37be3ea9444b@nixpkgs.nixlore.dev>
In-Reply-To: <577762@nixpkgs.nixlore.dev>
References: <577762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577762/commits/37be3ea9444b7bf5cd43cba28a0ccaacac187ca2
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
- Extract useSystemZstd and coreNetworkLibs helpers and drop unused rec on
  stdenv.mkDerivation.
- Patch stdlib/LibGit2_jll/src/LibGit2_jll.jl in postPatch to match
  nixpkgs' lib.versions.majorMinor libgit2.version (with grep guards so
  upstream format changes fail loudly), verified by an offline LibGit2
  functional smoke test in postInstallCheck to catch ABI breaks.
- In postInstall, use ln -sf for cert.pem on 1.12+ where
  USE_SYSTEM_LIBGIT2=1 skips staging the vendored copy.
- Gate the deps/curl.mk perl shebang substitution in postPatch to < 1.12,
  matching the dropped deps/openssl.mk patch.
- Set LD_LIBRARY_PATH on Linux and DYLD_FALLBACK_LIBRARY_PATH on Darwin to
  networkStackLibs during the build so base/Makefile's libwhich bare dlopen
  lookups succeed, and unset it in both preFixup and preInstallCheck so
  fixupPhase and checks run with a clean dynamic linker environment.
- Add deduplicated rpaths in postFixup: networkStackLibs on
  libjulia-internal (resolving the versioned symlink via realpath on
  Darwin and guarding install_name_tool -add_rpath with prefixed otool),
  and compressionLibs (zlib, plus zstd on 1.13+) on ELF libjulia-codegen,
  libLLVM, libexec/julia/lld, and libexec/julia/dsymutil.
- Skip upstream stdlib JLL stub tests asserting exact BinaryBuilder
  pinned version numbers, verified instead via postInstallCheck smoke tests
  (including zstd/zstdmt CLIs on 1.13+). Run postInstallCheck on Darwin
  for 1.12+ while keeping the full runtests.jl suite gated to Linux.
- Keep preFixup unchanged and attach postInstallCheck conditionally on
  useSystemNetworkStack so julia_110 and julia_111 derivation hashes stay
  identical.
- Drop the 1.13 LLVM zlib/zstd build rpath patch, which is only needed with
  the vendored libraries.

Assisted-by: Antigravity (Gemini 3.8 Flash)
Assisted-by: Antigravity (Gemini Neon)
---
 pkgs/development/compilers/julia/default.nix  |   6 -
 pkgs/development/compilers/julia/generic.nix  | 486 ++++++++++++------
 .../patches/1.13/0001-llvm-zlib-rpath.patch   |  19 -
 3 files changed, 341 insertions(+), 170 deletions(-)
 delete mode 100644 pkgs/development/compilers/julia/patches/1.13/0001-llvm-zlib-rpath.patch

diff --git a/pkgs/development/compilers/julia/default.nix b/pkgs/development/compilers/julia/default.nix
index 50aa8333538a..1901f3140884 100644
--- a/pkgs/development/compilers/julia/default.nix
+++ b/pkgs/development/compilers/julia/default.nix
@@ -159,12 +159,6 @@ in
       (import ./generic.nix {
         version = "1.13.4";
         hash = "sha256-VbtEQsiHo+mfKHtTxGf91eeON2NE6iqEhldC0Ton1xw=";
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
index 1ce1a561f986..edf2463e7ae1 100644
--- a/pkgs/development/compilers/julia/generic.nix
+++ b/pkgs/development/compilers/julia/generic.nix
@@ -18,8 +18,12 @@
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
@@ -28,6 +32,35 @@
 }:
 
 let
+  # Julia >= 1.12 swapped its vendored TLS stack from mbedtls to OpenSSL and
+  # supports the USE_SYSTEM_* build flags to link against system libraries.
+  # Sonames checked against Julia's stdlib JLL stubs (stdlib/*_jll):
+  #   libssl.so.3, libcrypto.so.3, libcurl.so.4, libgit2.so.1.9,
+  #   libssh2.so.1, libnghttp2.so.14, libz.so.1, libzstd.so.1
+  # libgit2 encodes MAJOR.MINOR in its soname (e.g. libgit2.so.1.9), so
+  # postPatch updates stdlib/LibGit2_jll/src/LibGit2_jll.jl to match nixpkgs'
+  # lib.versions.majorMinor libgit2.version, and postInstallCheck runs an
+  # offline LibGit2 functional smoke test to catch ABI incompatibilities.
+  useSystemNetworkStack = lib.versionAtLeast version "1.12";
+  useSystemZstd = useSystemNetworkStack && lib.versionAtLeast version "1.13";
+
+  coreNetworkLibs = [
+    openssl
+    curl
+    libgit2
+    libssh2
+    nghttp2
+  ];
+
+  compressionLibs = [
+    zlib
+  ]
+  ++ lib.optionals useSystemZstd [
+    zstd
+  ];
+
+  networkStackLibs = coreNetworkLibs ++ compressionLibs;
+
   skip_tests = [
     # test flaky on ofborg
     "channels"
@@ -59,163 +92,326 @@ let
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
+  ++ lib.optionals useSystemZstd [
+    "Zstd_jll"
   ];
 in
 
-stdenv.mkDerivation rec {
-  pname = "julia";
+stdenv.mkDerivation (
+  {
+    pname = "julia";
 
-  inherit version patches;
+    inherit version patches;
 
-  src = fetchurl {
-    url = "https://github.com/JuliaLang/julia/releases/download/v${version}/julia-${version}-full.tar.gz";
-    inherit hash;
-  };
+    src = fetchurl {
+      url = "https://github.com/JuliaLang/julia/releases/download/v${version}/julia-${version}-full.tar.gz";
+      inherit hash;
+    };
 
-  strictDeps = true;
-  __structuredAttrs = true;
+    strictDeps = true;
+    __structuredAttrs = true;
 
-  nativeBuildInputs = [
-    which
-    python3
-    gfortran
-    cmake
-    perl
-    gnum4
-    openssl
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    curl
-    darwin.DarwinTools
-    darwin.sigtool
-    darwin.autoSignDarwinBinariesHook
-    unzip
-  ];
+    nativeBuildInputs = [
+      which
+      python3
+      gfortran
+      cmake
+      perl
+      gnum4
+      openssl
+    ]
+    ++ lib.optionals useSystemZstd [
+      # base/Makefile symlinks the zstd CLI into libexec/julia for Pkg to use
+      # (assumes buildPlatform == hostPlatform, as Julia requires for sysimage generation)
+      zstd.bin
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      curl
+      darwin.DarwinTools
+      darwin.sigtool
+      darwin.autoSignDarwinBinariesHook
+      unzip
+    ];
 
-  buildInputs = [
-    libxml2
-    zlib
-  ]
-  ++ lib.optionals (lib.versionAtLeast version "1.11") [
-    cacert
-  ];
+    buildInputs = [
+      libxml2
+      zlib
+    ]
+    ++ lib.optionals (lib.versionAtLeast version "1.11") [
+      cacert
+    ]
+    ++ lib.optionals useSystemNetworkStack coreNetworkLibs
+    ++ lib.optionals useSystemZstd [
+      zstd
+    ];
 
-  dontUseCmakeConfigure = true;
+    dontUseCmakeConfigure = true;
 
-  postPatch = ''
-    patchShebangs .
-  ''
-  +
-    # curl's cd2nroff script is invoked with a `#!/usr/bin/env perl` shebang after
-    # its source is extracted, so `patchShebangs` can't reach it; fix it up during
-    # the extraction step itself.
+    postPatch = ''
+      patchShebangs .
     ''
-      substituteInPlace deps/curl.mk \
-        --replace-fail 'jxf $(notdir $<)' \
-                       'jxf $(notdir $<) && sed -i "s|/usr/bin/env perl|${lib.getExe buildPackages.perl}|" curl-$(CURL_VER)/scripts/cd2nroff'
+    +
+      lib.optionalString (!useSystemNetworkStack)
+        # curl's cd2nroff script is invoked with a `#!/usr/bin/env perl` shebang after
+        # its source is extracted, so `patchShebangs` can't reach it; fix it up during
+        # the extraction step itself.
+        ''
+          substituteInPlace deps/curl.mk \
+            --replace-fail 'jxf $(notdir $<)' \
+                           'jxf $(notdir $<) && sed -i "s|/usr/bin/env perl|${lib.getExe buildPackages.perl}|" curl-$(CURL_VER)/scripts/cd2nroff'
+        ''
+    + lib.optionalString (lib.versionOlder version "1.12") ''
+      substituteInPlace deps/tools/common.mk \
+        --replace-fail "CMAKE_COMMON := " "CMAKE_COMMON := ${lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.10"} "
     ''
-  + lib.optionalString (lib.versionOlder version "1.12") ''
-    substituteInPlace deps/tools/common.mk \
-      --replace-fail "CMAKE_COMMON := " "CMAKE_COMMON := ${lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.10"} "
-  ''
-  + lib.optionalString (lib.versionAtLeast version "1.12") ''
-    substituteInPlace deps/openssl.mk \
-      --replace-fail 'cd $(dir $<) && $(TAR) -zxf $<' \
-                     'cd $(dir $<) && $(TAR) -zxf $< && sed -i "s|/usr/bin/env perl|${lib.getExe buildPackages.perl}|" openssl-$(OPENSSL_VER)/Configure'
-  '';
-
-  preBuild = lib.optionalString (lib.versionAtLeast version "1.11") ''
-    # terminfo dirs normally inaccessible in build sandbox
-    export TERMINFO="${ncurses.out}/share/terminfo/";
-  '';
-
-  makeFlags = [
-    "prefix=$(out)"
-    "USE_BINARYBUILDER=0"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isx86_64 [
-    # https://github.com/JuliaCI/julia-buildkite/blob/main/utilities/build_envs.sh
-    "JULIA_CPU_TARGET=generic;sandybridge,-xsaveopt,clone_all;haswell,-rdrnd,base(1);x86-64-v4,-rdrnd,base(1)"
-    # OpenBLAS getarch CPU detection fails in Nix sandbox;
-    # Using NEHALEM as a baseline
-    "OPENBLAS_TARGET_ARCH=NEHALEM"
-    "OPENBLAS_DYNAMIC_ARCH=1"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isAarch64 [
-    "JULIA_CPU_TARGET=generic;cortex-a57;thunderx2t99;carmel,clone_all;apple-m1,base(3);neoverse-512tvb,base(3)"
-  ];
+    + lib.optionalString useSystemNetworkStack ''
+      # libgit2 encodes MAJOR.MINOR in its soname (e.g. libgit2.so.1.9), while
+      # upstream LibGit2_jll hardcodes its BinaryBuilder minor version. Match
+      # nixpkgs' libgit2 version dynamically; ABI compatibility is verified by
+      # the offline LibGit2 smoke test in postInstallCheck.
+      grep -Eq '"@rpath/libgit2\.[0-9]+\.[0-9]+\.dylib"' stdlib/LibGit2_jll/src/LibGit2_jll.jl
+      grep -Eq '"libgit2\.so\.[0-9]+\.[0-9]+"' stdlib/LibGit2_jll/src/LibGit2_jll.jl
+      sed -i -E \
+        -e 's|"@rpath/libgit2\.[0-9]+\.[0-9]+\.dylib"|"@rpath/libgit2.${lib.versions.majorMinor libgit2.version}.dylib"|' \
+        -e 's|"libgit2\.so\.[0-9]+\.[0-9]+"|"libgit2.so.${lib.versions.majorMinor libgit2.version}"|' \
+        stdlib/LibGit2_jll/src/LibGit2_jll.jl
+    '';
 
-  postInstall = ''
-    rm $out/share/julia/cert.pem
-    ln -s ${cacert}/etc/ssl/certs/ca-bundle.crt $out/share/julia/cert.pem
-  '';
-
-  # remove forbidden reference to $TMPDIR
-  preFixup = lib.optionalString stdenv.hostPlatform.isElf ''
-    for file in libcurl.so libgmpxx.so libmpfr.so; do
-      patchelf --shrink-rpath --allowed-rpath-prefixes ${builtins.storeDir} "$out/lib/julia/$file"
-    done
-  '';
-
-  # Code signing is done as part of the build process, but that
-  # doesn't quite work so we re-sign it here.
-  postFixup = lib.optionalString (stdenv.hostPlatform.isDarwin) ''
-    codesign -s - --force --entitlements ./contrib/mac/app/Entitlements.plist $out/bin/julia
-  '';
-
-  # tests are flaky for aarch64-linux on hydra
-  # some tests not working on aarch64-darwin for unrelated reasons
-  doInstallCheck =
-    stdenv.hostPlatform.isLinux
-    && (lib.versionAtLeast version "1.10" || !stdenv.hostPlatform.isAarch64);
-
-  preInstallCheck = ''
-    export JULIA_TEST_USE_MULTIPLE_WORKERS="true"
-    # Some tests require read/write access to $HOME.
-    # And $HOME cannot be equal to $TMPDIR as it causes test failures
-    export HOME=$(mktemp -d)
-  '';
-
-  installCheckPhase = ''
-    runHook preInstallCheck
-    # Command lifted from `test/Makefile`.
-    $out/bin/julia \
-      --check-bounds=yes \
-      --startup-file=no \
-      --depwarn=error \
-      $out/share/julia/test/runtests.jl \
-      --skip internet_required ${toString skip_tests}
-    runHook postInstallCheck
-  '';
-
-  dontStrip = true;
-
-  enableParallelBuilding = true;
-
-  env = lib.optionalAttrs (lib.versionOlder version "1.11" || stdenv.hostPlatform.isAarch64) {
-    NIX_CFLAGS_COMPILE = toString [
-      "-Wno-error=implicit-function-declaration"
-      "-Wno-error=incompatible-pointer-types"
-    ];
-  };
-
-  meta = {
-    inherit knownVulnerabilities;
-    description = "High-level performance-oriented dynamical language for technical computing";
-    mainProgram = "julia";
-    homepage = "https://julialang.org/";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      nickcao
-      joshniemela
-      thomasjm
-      taranarmo
-    ];
-    platforms = [
-      "x86_64-linux"
-      "aarch64-linux"
-      "aarch64-darwin"
+    preBuild = lib.optionalString (lib.versionAtLeast version "1.11") ''
+      # terminfo dirs normally inaccessible in build sandbox
+      export TERMINFO="${ncurses.out}/share/terminfo/";
+    '';
+
+    env =
+      (lib.optionalAttrs (lib.versionOlder version "1.11" || stdenv.hostPlatform.isAarch64) {
+        NIX_CFLAGS_COMPILE = toString [
+          "-Wno-error=implicit-function-declaration"
+          "-Wno-error=incompatible-pointer-types"
+        ];
+      })
+      // (lib.optionalAttrs useSystemNetworkStack (
+        # `base/Makefile` locates system libraries with Julia's `libwhich`
+        # helper, which resolves them via a bare dlopen(). Point the dynamic
+        # loader at `networkStackLibs` during the build.
+        if stdenv.hostPlatform.isDarwin then
+          { DYLD_FALLBACK_LIBRARY_PATH = lib.makeLibraryPath networkStackLibs; }
+        else
+          { LD_LIBRARY_PATH = lib.makeLibraryPath networkStackLibs; }
+      ));
+
+    makeFlags = [
+      "prefix=$(out)"
+      "USE_BINARYBUILDER=0"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isx86_64 [
+      # https://github.com/JuliaCI/julia-buildkite/blob/main/utilities/build_envs.sh
+      "JULIA_CPU_TARGET=generic;sandybridge,-xsaveopt,clone_all;haswell,-rdrnd,base(1);x86-64-v4,-rdrnd,base(1)"
+      # OpenBLAS getarch CPU detection fails in Nix sandbox;
+      # Using NEHALEM as a baseline
+      "OPENBLAS_TARGET_ARCH=NEHALEM"
+      "OPENBLAS_DYNAMIC_ARCH=1"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isAarch64 [
+      "JULIA_CPU_TARGET=generic;cortex-a57;thunderx2t99;carmel,clone_all;apple-m1,base(3);neoverse-512tvb,base(3)"
+    ]
+    ++ lib.optionals useSystemNetworkStack [
+      "USE_SYSTEM_OPENSSL=1"
+      "USE_SYSTEM_LIBSSH2=1"
+      "USE_SYSTEM_NGHTTP2=1"
+      "USE_SYSTEM_CURL=1"
+      "USE_SYSTEM_LIBGIT2=1"
+      "USE_SYSTEM_ZLIB=1"
+    ]
+    ++ lib.optionals useSystemZstd [
+      "USE_SYSTEM_ZSTD=1"
     ];
+
+    postInstall =
+      if useSystemNetworkStack then
+        ''
+          ln -sf ${cacert}/etc/ssl/certs/ca-bundle.crt $out/share/julia/cert.pem
+        ''
+      else
+        ''
+          rm $out/share/julia/cert.pem
+          ln -s ${cacert}/etc/ssl/certs/ca-bundle.crt $out/share/julia/cert.pem
+        '';
+
+    # remove forbidden reference to $TMPDIR
+    preFixup =
+      lib.optionalString useSystemNetworkStack ''
+        # Set in env for the build only; unset before fixupPhase so host tools
+        # and fixup hooks run with a clean dynamic linker environment.
+        unset ${if stdenv.hostPlatform.isDarwin then "DYLD_FALLBACK_LIBRARY_PATH" else "LD_LIBRARY_PATH"}
+      ''
+      + lib.optionalString stdenv.hostPlatform.isElf ''
+        for file in ${lib.optionalString (!useSystemNetworkStack) "libcurl.so "}libgmpxx.so libmpfr.so; do
+          patchelf --shrink-rpath --allowed-rpath-prefixes ${builtins.storeDir} "$out/lib/julia/$file"
+        done
+      '';
+
+    # Code signing is done as part of the build process, but that
+    # doesn't quite work so we re-sign it here.
+    postFixup =
+      lib.optionalString stdenv.hostPlatform.isDarwin ''
+        codesign -s - --force --entitlements ./contrib/mac/app/Entitlements.plist $out/bin/julia
+      ''
+      + lib.optionalString useSystemNetworkStack ''
+        # Julia's installer symlinks most system libraries into lib/julia under
+        # their unversioned names (libssl.so etc.), and zlib and zstd not at all,
+        # but the stdlib JLL stubs dlopen their exact sonames (libssl.so.3 etc.),
+        # which can only be resolved through the library search path of the
+        # caller (libjulia-internal). On ELF, libjulia-codegen, libLLVM, and lld
+        # also depend directly on system zlib (and zstd on 1.13+), but Julia's
+        # installer resets their RUNPATH to point only to lib/julia. Because
+        # patchelf --shrink-rpath in the fixup phase would drop non-NEEDED
+        # rpaths, add them here in postFixup.
+        ${lib.optionalString stdenv.hostPlatform.isElf ''
+          add_rpaths() {
+            local target="$1"
+            shift
+            local existing
+            existing=$(patchelf --print-rpath "$target")
+            for dir in "$@"; do
+              case ":$existing:" in
+                *":$dir:"*) ;;
+                *)
+                  patchelf --add-rpath "$dir" "$target"
+                  existing="$existing:$dir"
+                  ;;
+              esac
+            done
+          }
+          add_rpaths "$out/lib/julia/libjulia-internal.so" ${
+            lib.concatMapStringsSep " " (p: ''"${lib.getLib p}/lib"'') networkStackLibs
+          }
+          for target in "$out/lib/julia/libjulia-codegen.so" "$out/lib/julia/libLLVM.so" "$out/libexec/julia/lld" "$out/libexec/julia/dsymutil"; do
+            if [ -e "$target" ]; then
+              add_rpaths "$target" ${
+                lib.concatMapStringsSep " " (p: ''"${lib.getLib p}/lib"'') compressionLibs
+              }
+            fi
+          done
+        ''}
+        ${lib.optionalString stdenv.hostPlatform.isDarwin ''
+          target=$(realpath "$out/lib/julia/libjulia-internal.dylib")
+          test -f "$target"
+          existing=$(${stdenv.cc.bintools.targetPrefix}otool -l "$target" | awk '/cmd LC_RPATH/{getline; getline; print $2}')
+          for dir in ${lib.concatMapStringsSep " " (p: ''"${lib.getLib p}/lib"'') networkStackLibs}; do
+            if ! printf '%s\n' "$existing" | grep -Fxq "$dir"; then
+              ${stdenv.cc.bintools.targetPrefix}install_name_tool -add_rpath "$dir" "$target"
+              existing="$existing"$'\n'"$dir"
+            fi
+          done
+          codesign -s - --force "$target"
+        ''}
+      '';
+
+    # tests are flaky for aarch64-linux on hydra
+    # some tests not working on aarch64-darwin for unrelated reasons
+    # (still run postInstallCheck smoke tests on Darwin for 1.12+)
+    doInstallCheck =
+      (
+        stdenv.hostPlatform.isLinux && (lib.versionAtLeast version "1.10" || !stdenv.hostPlatform.isAarch64)
+      )
+      || (stdenv.hostPlatform.isDarwin && useSystemNetworkStack);
+
+    preInstallCheck =
+      lib.optionalString useSystemNetworkStack ''
+        # Set in env for the build only. Leaving it set would hide missing
+        # RUNPATH entries from the checks below.
+        unset ${if stdenv.hostPlatform.isDarwin then "DYLD_FALLBACK_LIBRARY_PATH" else "LD_LIBRARY_PATH"}
+      ''
+      + ''
+        export JULIA_TEST_USE_MULTIPLE_WORKERS="true"
+        # Some tests require read/write access to $HOME.
+        # And $HOME cannot be equal to $TMPDIR as it causes test failures
+        export HOME=$(mktemp -d)
+      '';
+
+    installCheckPhase = ''
+      runHook preInstallCheck
+    ''
+    + lib.optionalString (stdenv.hostPlatform.isLinux || !useSystemNetworkStack) ''
+      # Command lifted from `test/Makefile`.
+      $out/bin/julia \
+        --check-bounds=yes \
+        --startup-file=no \
+        --depwarn=error \
+        $out/share/julia/test/runtests.jl \
+        --skip internet_required ${toString skip_tests}
+    ''
+    + ''
+      runHook postInstallCheck
+    '';
+
+    dontStrip = true;
+
+    enableParallelBuilding = true;
+
+    meta = {
+      inherit knownVulnerabilities;
+      description = "High-level performance-oriented dynamical language for technical computing";
+      mainProgram = "julia";
+      homepage = "https://julialang.org/";
+      license = lib.licenses.mit;
+      maintainers = with lib.maintainers; [
+        nickcao
+        joshniemela
+        thomasjm
+        taranarmo
+      ];
+      platforms = [
+        "x86_64-linux"
+        "aarch64-linux"
+        "aarch64-darwin"
+      ];
+    }
+    // extraMeta;
+  }
+  // lib.optionalAttrs useSystemNetworkStack {
+    postInstallCheck = ''
+      # Smoke-test that devendored stdlib JLL stubs can be loaded and dlopened
+      $out/bin/julia --startup-file=no -e '
+        using OpenSSL_jll, LibCURL_jll, LibGit2_jll, LibSSH2_jll, nghttp2_jll, Zlib_jll
+        ${lib.optionalString useSystemZstd "using Zstd_jll"}
+        using LibGit2
+        mktempdir() do dir
+          src = joinpath(dir, "src")
+          dst = joinpath(dir, "dst")
+          repo = LibGit2.init(src)
+          write(joinpath(src, "hello.txt"), "ok\n")
+          LibGit2.add!(repo, "hello.txt")
+          sig = LibGit2.Signature("Nix", "nix@localhost")
+          LibGit2.commit(repo, "init"; author=sig, committer=sig)
+          close(repo)
+          cloned = LibGit2.clone(src, dst)
+          @assert read(joinpath(dst, "hello.txt"), String) == "ok\n"
+          close(cloned)
+        end
+      '
+      if [ -f "$out/libexec/julia/lld" ]; then
+        "$out/libexec/julia/lld" -flavor gnu --version
+      fi
+      if [ -f "$out/libexec/julia/dsymutil" ]; then
+        "$out/libexec/julia/dsymutil" --version
+      fi
+      ${lib.optionalString useSystemZstd ''
+        "$out/libexec/julia/zstd" --version
+        "$out/libexec/julia/zstdmt" --version
+      ''}
+    '';
   }
-  // extraMeta;
-}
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
