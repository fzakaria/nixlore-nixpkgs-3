From: "John Ericson" <Ericson2314@Yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell infra: Fix cross compilation to work with new system
Date: Tue, 18 Apr 2017 01:49:30 +0000
Message-ID: <24983.patch.59249b9554d5@nixpkgs.nixlore.dev>
In-Reply-To: <24983@nixpkgs.nixlore.dev>
References: <24983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24983/commits/59249b9554d5503761262de9d44fac46a05acf61
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ghc/8.2.1.nix      | 201 +++++++++++------
 pkgs/development/compilers/ghc/head.nix       | 211 ++++++++++++------
 pkgs/development/haskell-modules/default.nix  |   2 +
 .../haskell-modules/generic-builder.nix       |  34 +--
 .../haskell-modules/make-package-set.nix      |  23 +-
 .../haskell-modules/with-packages-wrapper.nix |   5 +-
 .../darwin/ghc-standalone-archive/default.nix |   2 +-
 pkgs/top-level/haskell-packages.nix           |  61 ++---
 8 files changed, 343 insertions(+), 196 deletions(-)

diff --git a/pkgs/development/compilers/ghc/8.2.1.nix b/pkgs/development/compilers/ghc/8.2.1.nix
index 6b0cdf4fbdc5..f69a65aa572f 100644
--- a/pkgs/development/compilers/ghc/8.2.1.nix
+++ b/pkgs/development/compilers/ghc/8.2.1.nix
@@ -1,29 +1,58 @@
-{ stdenv, lib, fetchurl, bootPkgs, perl, ncurses, libiconv, binutils, coreutils
+{ stdenv, fetchurl, bootPkgs, perl, binutils, coreutils
 , autoconf, automake, happy, alex, python3, sphinx, hscolour
-, buildPlatform, targetPlatform , selfPkgs, cross ? null
-
-  # If enabled GHC will be build with the GPL-free but slower integer-simple
+, ncurses, gmp, libffi
+, __targetPackages
+, buildPlatform, hostPlatform, targetPlatform
+
+, # LLVM is conceptually a run-time-only depedendency, but for
+  # non-x86, we need LLVM to bootstrap later stages, so it becomes a
+  # build-time dependency too.
+  #
+  # We generally want the latest llvm package set, which would normally be
+  # `llvmPackages` on most platforms. But on Darwin, the default is the version
+  # released with OSX, so we force 3.9, which is the correct version at this
+  # time.
+  #
+  # TODO: redundancy betweeen the configuration files and this in
+  # picking the appropriate LLVM version.
+  llvmPackages_39
+
+, # If enabled, GHC will be build with the GPL-free but slower integer-simple
   # library instead of the faster but GPLed integer-gmp library.
-, enableIntegerSimple ? false, gmp
+  enableIntegerSimple ? targetPlatform != hostPlatform
+
+, # If enabled, use -fPIC when compiling static libs.
+  enableRelocatedStaticLibs ? targetPlatform != hostPlatform
+
+, # TODO: Make false by default
+  useVendoredLibffi ? true
+
+, # Whether to build dynamic libs for the standard library (on the target
+  # platform). Static libs are always built.
+  dynamic ? let triple = targetPlatform.config;
+    # On iOS, dynamic linking is not supported
+    in !(stdenv.lib.strings.hasPrefix "aarch64-apple-darwin" triple)
+    && !(stdenv.lib.strings.hasPrefix "arm-apple-darwin" triple)
 }:
 
 let
   inherit (bootPkgs) ghc;
+
   version = "8.2.1-rc2";
   preReleaseName = "ghc-8.2.0.20170507";
-  commonBuildInputs = [ alex autoconf automake ghc happy hscolour perl python3 sphinx ];
-  commonPreConfigure =  ''
-    sed -i -e 's|-isysroot /Developer/SDKs/MacOSX10.5.sdk||' configure
-  '' + stdenv.lib.optionalString (!stdenv.isDarwin) ''
-    export NIX_LDFLAGS="$NIX_LDFLAGS -rpath $out/lib/${preReleaseName}"
-  '' + stdenv.lib.optionalString stdenv.isDarwin ''
-    export NIX_LDFLAGS+=" -no_dtrace_dof"
-  '' + stdenv.lib.optionalString enableIntegerSimple ''
-    echo "INTEGER_LIBRARY=integer-simple" > mk/build.mk
-  '';
-in stdenv.mkDerivation (rec {
+
+  targetStdenv = __targetPackages.stdenv;
+  prefix = stdenv.lib.optionalString
+    (targetPlatform != hostPlatform)
+    "${targetPlatform.config}-";
+  underscorePrefix = stdenv.lib.optionalString
+    (targetPlatform != hostPlatform)
+    "${stdenv.lib.replaceStrings ["-"] ["_"] targetPlatform.config}_";
+
+  llvmPackages = llvmPackages_39;
+in stdenv.mkDerivation rec {
   inherit version;
-  name = "ghc-${version}";
+  name = "${prefix}ghc-${version}";
 
   src = fetchurl {
     url = "https://downloads.haskell.org/~ghc/${version}/${preReleaseName}-src.tar.xz";
@@ -32,33 +61,111 @@ in stdenv.mkDerivation (rec {
 
   postPatch = "patchShebangs .";
 
-  preConfigure = commonPreConfigure;
+  #v p dyn
+  preConfigure = stdenv.lib.optionalString (targetPlatform != hostPlatform)''
+    sed 's|#BuildFlavour  = quick-cross|BuildFlavour  = perf-cross|' mk/build.mk.sample > mk/build.mk
+    echo 'Stage1Only = YES' >> mk/build.mk
+  '' + stdenv.lib.optionalString (targetPlatform != hostPlatform && dynamic) ''
+    echo 'DYNAMIC_GHC_PROGRAMS = YES' >> mk/build.mk
+  '' + stdenv.lib.optionalString enableRelocatedStaticLibs ''
+    echo 'GhcLibHcOpts += -fPIC' >> mk/build.mk
+    echo 'GhcRtsHcOpts += -fPIC' >> mk/build.mk
+  '' + stdenv.lib.optionalString enableIntegerSimple ''
+    echo "INTEGER_LIBRARY = integer-simple" >> mk/build.mk
+  '' + ''
+    sed -i -e 's|-isysroot /Developer/SDKs/MacOSX10.5.sdk||' configure
+  '' +
+    ( if targetPlatform.isDarwin
+      then ''
+        export NIX_LDFLAGS+=" -no_dtrace_dof"
+      '' else ''
+        export NIX_LDFLAGS="$NIX_LDFLAGS -rpath $out/lib/${preReleaseName}"
+      ''); # perf-cross
+
+  nativeBuildInputs = stdenv.lib.optionals (targetPlatform != hostPlatform) [
+    alex autoconf automake ghc happy hscolour perl python3 sphinx
+    ncurses.dev
+  ] ++ stdenv.lib.optionals (!enableIntegerSimple && targetPlatform != hostPlatform) [
+    gmp.dev
+  ] ++ stdenv.lib.optionals (!useVendoredLibffi) [
+    libffi.dev
+  ];
+
+  buildInputs = stdenv.lib.optionals (targetPlatform == hostPlatform) [
+    alex autoconf automake ghc happy hscolour perl python3 sphinx
+  ] ++ stdenv.lib.optionals (targetPlatform != hostPlatform) [
+    targetStdenv.cc
+
+    # Stringly speaking, LLVM is only needed for platforms the native
+    # code generator does not support, but using it when
+    # cross-compiling anywhere.
+    llvmPackages.llvm
+
+    ncurses.dev __targetPackages.ncurses.dev
+  ] ++ stdenv.lib.optionals (!enableIntegerSimple && targetPlatform != hostPlatform) [
+    gmp.dev __targetPackages.gmp.dev
+  ] ++ stdenv.lib.optionals (!useVendoredLibffi) [
+    libffi.dev __targetPackages.libffi.dev
+  ];
+
+  propagatedBuildInputs = stdenv.lib.optionals (targetPlatform != hostPlatform) [
+    ncurses.out __targetPackages.ncurses.out
+  ] ++ stdenv.lib.optionals (!enableIntegerSimple && targetPlatform != hostPlatform) [
+    gmp.out __targetPackages.gmp.out
+  ] ++ stdenv.lib.optionals (!useVendoredLibffi) [
+    libffi.out __targetPackages.libffi.out
+  ] ++ stdenv.lib.optionals (targetPlatform != hostPlatform && targetPlatform.libc == "libsystem") [
+    __targetPackages.libiconv
+  ];
 
-  buildInputs = commonBuildInputs;
+  # Hack so that envHooks are run for build inputs and crossEnvHooks for host
+  # inputs. In the future stdenv's setup.sh will be changed to avoid this need.
+  crossConfig = if targetPlatform != hostPlatform then "hack" else null;
 
   enableParallelBuilding = true;
 
   configureFlags = [
-    "CC=${stdenv.cc}/bin/cc"
-    "--with-curses-includes=${ncurses.dev}/include" "--with-curses-libraries=${ncurses.out}/lib"
+    "CC=${targetStdenv.cc or stdenv.cc}/bin/${prefix}cc"
+  # TODO: With Cross rebuild (need to fix hooks) remove these `--with-*` altogether
+  ] ++ stdenv.lib.optionals (targetPlatform == hostPlatform) [
+    "--with-curses-includes=${__targetPackages.ncurses.dev}/include"
+    "--with-curses-libraries=${__targetPackages.ncurses.out}/lib"
+  ] ++ [
     "--datadir=$doc/share/doc/ghc"
-  ] ++ stdenv.lib.optional (! enableIntegerSimple) [
-    "--with-gmp-includes=${gmp.dev}/include" "--with-gmp-libraries=${gmp.out}/lib"
-  ] ++ stdenv.lib.optional stdenv.isDarwin [
-    "--with-iconv-includes=${libiconv}/include" "--with-iconv-libraries=${libiconv}/lib"
+  ] ++ stdenv.lib.optionals (targetPlatform == hostPlatform && !enableIntegerSimple) [
+    "--with-gmp-includes=${__targetPackages.gmp.dev}/include"
+    "--with-gmp-libraries=${__targetPackages.gmp.out}/lib"
+  ] ++ stdenv.lib.optionals (targetPlatform == hostPlatform && targetPlatform.isDarwin) [
+    "--with-iconv-includes=${__targetPackages.libiconv}/include"
+    "--with-iconv-libraries=${__targetPackages.libiconv}/lib"
+  ] ++ stdenv.lib.optionals (targetPlatform != hostPlatform) [
+
+    # TODO: next rebuild make these unconditional
+    #"--build=x86_64-unknown-linux-gnu"#${buildPlatform.config}"
+    #"--host=x86_64-unknown-linux-gnu"#${hostPlatform.config}"
+    "--target=${targetPlatform.config}"
+
+    "--enable-bootstrap-with-devel-snapshot"
+    "--verbose"
+    #"--with-system-libffi"
+  ] ++ stdenv.lib.optionals (targetPlatform.config == "aarch64-apple-darwin14") [
+    # fix for iOS: https://www.reddit.com/r/haskell/comments/4ttdz1/building_an_osxi386_to_iosarm64_cross_compiler/d5qvd67/
+    "--disable-large-address-space"
   ];
 
   # required, because otherwise all symbols from HSffi.o are stripped, and
   # that in turn causes GHCi to abort
-  stripDebugFlags = [ "-S" ] ++ stdenv.lib.optional (!stdenv.isDarwin) "--keep-file-symbols";
+  stripDebugFlags = [ "-S" ] ++ stdenv.lib.optional (!targetPlatform.isDarwin) "--keep-file-symbols";
 
   checkTarget = "test";
 
+  # zsh and other shells are smart about `{ghc}` but bash isn't, and doesn't
+  # treat that as a unary `{x,y,z,..}` repetition.
   postInstall = ''
-    paxmark m $out/lib/${preReleaseName}/bin/{ghc,haddock}
+    paxmark m $out/lib/${preReleaseName}/bin/${if targetPlatform != hostPlatform then "ghc" else "{ghc,haddock}"}
 
     # Install the bash completion file.
-    install -D -m 444 utils/completion/ghc.bash $out/share/bash-completion/completions/ghc
+    install -D -m 444 utils/completion/ghc.bash $out/share/bash-completion/completions/${prefix}ghc
 
     # Patch scripts to include "readelf" and "cat" in $PATH.
     for i in "$out/bin/"*; do
@@ -72,11 +179,8 @@ in stdenv.mkDerivation (rec {
 
   passthru = {
     inherit bootPkgs;
-  } // stdenv.lib.optionalAttrs (targetPlatform != buildPlatform) {
-    crossCompiler = selfPkgs.ghc.override {
-      cross = targetPlatform;
-      bootPkgs = selfPkgs;
-    };
+
+    inherit llvmPackages;
   };
 
   meta = {
@@ -85,33 +189,4 @@ in stdenv.mkDerivation (rec {
     maintainers = with stdenv.lib.maintainers; [ marcweber andres peti ];
     inherit (ghc.meta) license platforms;
   };
-
-} // stdenv.lib.optionalAttrs (cross != null) {
-  name = "${cross.config}-ghc-${version}";
-
-  preConfigure = commonPreConfigure + ''
-    sed 's|#BuildFlavour  = quick-cross|BuildFlavour  = perf-cross|' mk/build.mk.sample > mk/build.mk
-  '';
-
-  configureFlags = [
-    "CC=${stdenv.ccCross}/bin/${cross.config}-cc"
-    "LD=${stdenv.binutils}/bin/${cross.config}-ld"
-    "AR=${stdenv.binutils}/bin/${cross.config}-ar"
-    "NM=${stdenv.binutils}/bin/${cross.config}-nm"
-    "RANLIB=${stdenv.binutils}/bin/${cross.config}-ranlib"
-    "--target=${cross.config}"
-    "--enable-bootstrap-with-devel-snapshot"
-  ] ++
-    # fix for iOS: https://www.reddit.com/r/haskell/comments/4ttdz1/building_an_osxi386_to_iosarm64_cross_compiler/d5qvd67/
-    lib.optional (cross.config or null == "aarch64-apple-darwin14") "--disable-large-address-space";
-
-  buildInputs = commonBuildInputs ++ [ stdenv.ccCross stdenv.binutils ];
-
-  dontSetConfigureCross = true;
-
-  passthru = {
-    inherit bootPkgs cross;
-    cc = "${stdenv.ccCross}/bin/${cross.config}-cc";
-    ld = "${stdenv.binutils}/bin/${cross.config}-ld";
-  };
-})
+}
diff --git a/pkgs/development/compilers/ghc/head.nix b/pkgs/development/compilers/ghc/head.nix
index f199048353c0..2bf3e8a40c75 100644
--- a/pkgs/development/compilers/ghc/head.nix
+++ b/pkgs/development/compilers/ghc/head.nix
@@ -1,35 +1,59 @@
-{ stdenv, lib, fetchgit, bootPkgs, perl, ncurses, libiconv, binutils, coreutils
-, autoconf, automake, happy, alex, python3, buildPlatform, targetPlatform
-, selfPkgs, cross ? null
-
-  # If enabled GHC will be build with the GPL-free but slower integer-simple
+{ stdenv, fetchgit, bootPkgs, perl, binutils, coreutils
+, autoconf, automake, happy, alex, python3
+, ncurses, gmp, libffi
+, __targetPackages
+, buildPlatform, hostPlatform, targetPlatform
+
+, # LLVM is conceptually a run-time-only depedendency, but for
+  # non-x86, we need LLVM to bootstrap later stages, so it becomes a
+  # build-time dependency too.
+  #
+  # We generally want the latest llvm package set, which would normally be
+  # `llvmPackages` on most platforms. But on Darwin, the default is the version
+  # released with OSX, so we force 3.9, which is the correct version at this
+  # time.
+  #
+  # TODO: redundancy betweeen the configuration files and this in
+  # picking the appropriate LLVM version.
+  llvmPackages_39
+
+, # If enabled, GHC will be build with the GPL-free but slower integer-simple
   # library instead of the faster but GPLed integer-gmp library.
-, enableIntegerSimple ? false, gmp
+  enableIntegerSimple ? targetPlatform != hostPlatform
+
+, # If enabled, use -fPIC when compiling static libs.
+  enableRelocatedStaticLibs ? targetPlatform != hostPlatform
+
+, # TODO: Make false by default
+  useVendoredLibffi ? true
+
+, # Whether to build dynamic libs for the standard library (on the target
+  # platform). Static libs are always built.
+  dynamic ? let triple = targetPlatform.config;
+    # On iOS, dynamic linking is not supported
+    in !(stdenv.lib.strings.hasPrefix "aarch64-apple-darwin" triple)
+    && !(stdenv.lib.strings.hasPrefix "arm-apple-darwin" triple)
 }:
 
 let
   inherit (bootPkgs) ghc;
 
-  commonBuildInputs = [ ghc perl autoconf automake happy alex python3 ];
-
   version = "8.1.20170106";
   rev = "b4f2afe70ddbd0576b4eba3f82ba1ddc52e9b3bd";
 
-  commonPreConfigure =  ''
-    echo ${version} >VERSION
-    echo ${rev} >GIT_COMMIT_ID
-    ./boot
-    sed -i -e 's|-isysroot /Developer/SDKs/MacOSX10.5.sdk||' configure
-  '' + stdenv.lib.optionalString (!stdenv.isDarwin) ''
-    export NIX_LDFLAGS="$NIX_LDFLAGS -rpath $out/lib/ghc-${version}"
-  '' + stdenv.lib.optionalString stdenv.isDarwin ''
-    export NIX_LDFLAGS+=" -no_dtrace_dof"
-  '' + stdenv.lib.optionalString enableIntegerSimple ''
-    echo "INTEGER_LIBRARY=integer-simple" > mk/build.mk
-  '';
-in stdenv.mkDerivation (rec {
+  targetStdenv = __targetPackages.stdenv;
+  prefix = stdenv.lib.optionalString
+    (targetPlatform != hostPlatform)
+    "${targetPlatform.config}-";
+  underscorePrefix = stdenv.lib.optionalString
+    (targetPlatform != hostPlatform)
+    "${stdenv.lib.replaceStrings ["-"] ["_"] targetPlatform.config}_";
+
+  llvmPackages = llvmPackages_39;
+
+in stdenv.mkDerivation rec {
   inherit version rev;
-  name = "ghc-${version}";
+  name = "${prefix}ghc-${version}";
 
   src = fetchgit {
     url = "git://git.haskell.org/ghc.git";
@@ -39,33 +63,114 @@ in stdenv.mkDerivation (rec {
 
   postPatch = "patchShebangs .";
 
-  preConfigure = commonPreConfigure;
+  #v p dyn
+  preConfigure = stdenv.lib.optionalString (targetPlatform != hostPlatform)''
+    sed 's|#BuildFlavour  = quick-cross|BuildFlavour  = perf-cross|' mk/build.mk.sample > mk/build.mk
+    echo 'Stage1Only = YES' >> mk/build.mk
+  '' + stdenv.lib.optionalString (targetPlatform != hostPlatform && dynamic) ''
+    echo 'DYNAMIC_GHC_PROGRAMS = YES' >> mk/build.mk
+  '' + stdenv.lib.optionalString enableRelocatedStaticLibs ''
+    echo 'GhcLibHcOpts += -fPIC' >> mk/build.mk
+    echo 'GhcRtsHcOpts += -fPIC' >> mk/build.mk
+  '' + stdenv.lib.optionalString enableIntegerSimple ''
+    echo "INTEGER_LIBRARY = integer-simple" >> mk/build.mk
+  '' + ''
+    echo ${version} >VERSION
+    echo ${rev} >GIT_COMMIT_ID
+    ./boot
+    sed -i -e 's|-isysroot /Developer/SDKs/MacOSX10.5.sdk||' configure
+  '' +
+    ( if targetPlatform.isDarwin
+      then ''
+        export NIX_LDFLAGS+=" -no_dtrace_dof"
+      '' else ''
+        export NIX_LDFLAGS="$NIX_LDFLAGS -rpath $out/lib/ghc-${version}"
+      ''); # perf-cross
+
+  nativeBuildInputs = stdenv.lib.optionals (targetPlatform != hostPlatform) [
+    ghc perl autoconf automake happy alex python3
+    ncurses.dev
+  ] ++ stdenv.lib.optionals (!enableIntegerSimple && targetPlatform != hostPlatform) [
+    gmp.dev
+  ] ++ stdenv.lib.optionals (!useVendoredLibffi) [
+    libffi.dev
+  ];
 
-  buildInputs = commonBuildInputs;
+  buildInputs = stdenv.lib.optionals (targetPlatform == hostPlatform) [
+    ghc perl autoconf automake happy alex python3
+  ] ++ stdenv.lib.optionals (targetPlatform != hostPlatform) [
+    targetStdenv.cc
+
+    # Stringly speaking, LLVM is only needed for platforms the native
+    # code generator does not support, but using it when
+    # cross-compiling anywhere.
+    llvmPackages.llvm
+
+    ncurses.dev __targetPackages.ncurses.dev
+  ] ++ stdenv.lib.optionals (!enableIntegerSimple && targetPlatform != hostPlatform) [
+    gmp.dev __targetPackages.gmp.dev
+  ] ++ stdenv.lib.optionals (!useVendoredLibffi) [
+    libffi.dev __targetPackages.libffi.dev
+  ];
+
+  propagatedBuildInputs = stdenv.lib.optionals (targetPlatform != hostPlatform) [
+    ncurses.out __targetPackages.ncurses.out
+  ] ++ stdenv.lib.optionals (!enableIntegerSimple && targetPlatform != hostPlatform) [
+    gmp.out __targetPackages.gmp.out
+  ] ++ stdenv.lib.optionals (!useVendoredLibffi) [
+    libffi.out __targetPackages.libffi.out
+  ] ++ stdenv.lib.optionals (targetPlatform != hostPlatform && targetPlatform.libc == "libsystem") [
+    __targetPackages.libiconv
+  ];
+
+  # Hack so that envHooks are run for build inputs and crossEnvHooks for host
+  # inputs. In the future stdenv's setup.sh will be changed to avoid this need.
+  crossConfig = if targetPlatform != hostPlatform then "hack" else null;
 
   enableParallelBuilding = true;
 
   configureFlags = [
-    "CC=${stdenv.cc}/bin/cc"
-    "--with-curses-includes=${ncurses.dev}/include" "--with-curses-libraries=${ncurses.out}/lib"
+    "CC=${targetStdenv.cc or stdenv.cc}/bin/${prefix}cc"
+  # TODO: With Cross rebuild (need to fix hooks) remove these `--with-*` altogether
+  ] ++ stdenv.lib.optionals (targetPlatform == hostPlatform) [
+    "--with-curses-includes=${__targetPackages.ncurses.dev}/include"
+    "--with-curses-libraries=${__targetPackages.ncurses.out}/lib"
+  ] ++ [
     "--datadir=$doc/share/doc/ghc"
-  ] ++ stdenv.lib.optional (! enableIntegerSimple) [
-    "--with-gmp-includes=${gmp.dev}/include" "--with-gmp-libraries=${gmp.out}/lib"
-  ] ++ stdenv.lib.optional stdenv.isDarwin [
-    "--with-iconv-includes=${libiconv}/include" "--with-iconv-libraries=${libiconv}/lib"
+  ] ++ stdenv.lib.optionals (targetPlatform == hostPlatform && !enableIntegerSimple) [
+    "--with-gmp-includes=${__targetPackages.gmp.dev}/include"
+    "--with-gmp-libraries=${__targetPackages.gmp.out}/lib"
+  ] ++ stdenv.lib.optionals (targetPlatform == hostPlatform && targetPlatform.isDarwin) [
+    "--with-iconv-includes=${__targetPackages.libiconv}/include"
+    "--with-iconv-libraries=${__targetPackages.libiconv}/lib"
+  ] ++ stdenv.lib.optionals (targetPlatform != hostPlatform) [
+
+    # TODO: next rebuild make these unconditional
+    #"--build=x86_64-unknown-linux-gnu"#${buildPlatform.config}"
+    #"--host=x86_64-unknown-linux-gnu"#${hostPlatform.config}"
+    "--target=${targetPlatform.config}"
+
+    "--enable-bootstrap-with-devel-snapshot"
+    "--verbose"
+    #"--with-system-libffi"
+  ] ++ stdenv.lib.optionals (targetPlatform.config == "aarch64-apple-darwin14") [
+    # fix for iOS: https://www.reddit.com/r/haskell/comments/4ttdz1/building_an_osxi386_to_iosarm64_cross_compiler/d5qvd67/
+    "--disable-large-address-space"
   ];
 
   # required, because otherwise all symbols from HSffi.o are stripped, and
   # that in turn causes GHCi to abort
-  stripDebugFlags = [ "-S" ] ++ stdenv.lib.optional (!stdenv.isDarwin) "--keep-file-symbols";
+  stripDebugFlags = [ "-S" ] ++ stdenv.lib.optional (!targetPlatform.isDarwin) "--keep-file-symbols";
 
   checkTarget = "test";
 
+  # zsh and other shells are smart about `{ghc}` but bash isn't, and doesn't
+  # treat that as a unary `{x,y,z,..}` repetition.
   postInstall = ''
-    paxmark m $out/lib/${name}/bin/{ghc,haddock}
+    paxmark m $out/lib/${name}/bin/${if targetPlatform != hostPlatform then "ghc" else "{ghc,haddock}"}
 
     # Install the bash completion file.
-    install -D -m 444 utils/completion/ghc.bash $out/share/bash-completion/completions/ghc
+    install -D -m 444 utils/completion/ghc.bash $out/share/bash-completion/completions/${prefix}ghc
 
     # Patch scripts to include "readelf" and "cat" in $PATH.
     for i in "$out/bin/"*; do
@@ -79,11 +184,8 @@ in stdenv.mkDerivation (rec {
 
   passthru = {
     inherit bootPkgs;
-  } // stdenv.lib.optionalAttrs (targetPlatform != buildPlatform) {
-    crossCompiler = selfPkgs.ghc.override {
-      cross = targetPlatform;
-      bootPkgs = selfPkgs;
-    };
+
+    inherit llvmPackages;
   };
 
   meta = {
@@ -92,35 +194,4 @@ in stdenv.mkDerivation (rec {
     maintainers = with stdenv.lib.maintainers; [ marcweber andres peti ];
     inherit (ghc.meta) license platforms;
   };
-
-} // stdenv.lib.optionalAttrs (cross != null) {
-  name = "${cross.config}-ghc-${version}";
-
-  preConfigure = commonPreConfigure + ''
-    sed 's|#BuildFlavour  = quick-cross|BuildFlavour  = perf-cross|' mk/build.mk.sample > mk/build.mk
-  '';
-
-  configureFlags = [
-    "CC=${stdenv.cc}/bin/${cross.config}-cc"
-    "LD=${stdenv.cc}/bin/${cross.config}-ld"
-    "AR=${stdenv.cc}/bin/${cross.config}-ar"
-    "NM=${stdenv.cc}/bin/${cross.config}-nm"
-    "RANLIB=${stdenv.cc}/bin/${cross.config}-ranlib"
-    "--target=${cross.config}"
-    "--enable-bootstrap-with-devel-snapshot"
-  ] ++
-    # fix for iOS: https://www.reddit.com/r/haskell/comments/4ttdz1/building_an_osxi386_to_iosarm64_cross_compiler/d5qvd67/
-    lib.optional (cross.config or null == "aarch64-apple-darwin14") "--disable-large-address-space";
-
-  buildInputs = commonBuildInputs;
-
-  configurePlatforms = [];
-
-  passthru = {
-    inherit bootPkgs cross;
-
-    cc = "${stdenv.cc}/bin/${cross.config}-cc";
-
-    ld = "${stdenv.cc}/bin/${cross.config}-ld";
-  };
-})
+}
diff --git a/pkgs/development/haskell-modules/default.nix b/pkgs/development/haskell-modules/default.nix
index 6b5812cd07f5..d1bd78a2ceb8 100644
--- a/pkgs/development/haskell-modules/default.nix
+++ b/pkgs/development/haskell-modules/default.nix
@@ -1,4 +1,6 @@
 { pkgs, stdenv, ghc, all-cabal-hashes
+, buildPlatform, hostPlatform
+, buildPackages
 , compilerConfig ? (self: super: {})
 , packageSetConfig ? (self: super: {})
 , overrides ? (self: super: {})
diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 38d74178e2e2..ac231c35d990 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -1,6 +1,12 @@
-{ stdenv, fetchurl, ghc, pkgconfig, glibcLocales, coreutils, gnugrep, gnused
-, jailbreak-cabal, hscolour, cpphs, nodejs, lib
-}: let isCross = (ghc.cross or null) != null; in
+{ stdenv, buildPackages, ghc
+, jailbreak-cabal, hscolour, cpphs, nodejs
+, buildPlatform, hostPlatform
+}:
+
+let
+  isCross = buildPlatform != hostPlatform;
+  inherit (buildPackages) fetchurl pkgconfig binutils coreutils gnugrep gnused glibcLocales;
+in
 
 { pname
 , dontStrip ? (ghc.isGhcjs or false)
@@ -19,8 +25,8 @@
 , enableLibraryProfiling ? false
 , enableExecutableProfiling ? false
 # TODO enable shared libs for cross-compiling
-, enableSharedExecutables ? !isCross && (((ghc.isGhcjs or false) || stdenv.lib.versionOlder "7.7" ghc.version))
-, enableSharedLibraries ? !isCross && (((ghc.isGhcjs or false) || stdenv.lib.versionOlder "7.7" ghc.version))
+, enableSharedExecutables ? ((ghc.isGhcjs or false) || stdenv.lib.versionOlder "7.7" ghc.version)
+, enableSharedLibraries ? ((ghc.isGhcjs or false) || stdenv.lib.versionOlder "7.7" ghc.version)
 , enableSplitObjs ? null # OBSOLETE, use enableDeadCodeElimination
 , enableDeadCodeElimination ? (!stdenv.isDarwin)  # TODO: use -dead_strip  for darwin
 , enableStaticLibraries ? true
@@ -52,7 +58,7 @@
 , shellHook ? ""
 , coreSetup ? false # Use only core packages to build Setup.hs.
 , useCpphs ? false
-, hardeningDisable ? lib.optional (ghc.isHaLVM or false) "all"
+, hardeningDisable ? stdenv.lib.optional (ghc.isHaLVM or false) "all"
 } @ args:
 
 assert editedCabalFile != null -> revision != null;
@@ -96,11 +102,12 @@ let
   enableParallelBuilding = (versionOlder "7.8" ghc.version && !hasActiveLibrary) || versionOlder "8.0.1" ghc.version;
 
   crossCabalFlags = [
-    "--with-ghc=${ghc.cross.config}-ghc"
-    "--with-ghc-pkg=${ghc.cross.config}-ghc-pkg"
-    "--with-gcc=${ghc.cc}"
-    "--with-ld=${ghc.ld}"
+    "--with-ghc=${crossPrefix}ghc"
+    "--with-ghc-pkg=${crossPrefix}ghc-pkg"
+    "--with-gcc=${crossPrefix}cc"
+    "--with-ld=${crossPrefix}ld"
     "--with-hsc2hs=${nativeGhc}/bin/hsc2hs"
+    "--with-strip=${binutils}/bin/${crossPrefix}strip"
   ] ++ (if isHaLVM then [] else ["--hsc2hs-options=--cross-compile"]);
 
   crossCabalFlagsString =
@@ -127,7 +134,7 @@ let
   ] ++ optionals isGhcjs [
     "--ghcjs"
   ] ++ optionals isCross ([
-    "--configure-option=--host=${ghc.cross.config}"
+    "--configure-option=--host=${hostPlatform.config}"
   ] ++ crossCabalFlags);
 
   setupCompileFlags = [
@@ -162,7 +169,7 @@ let
   setupBuilder = if isCross then "${nativeGhc}/bin/ghc" else ghcCommand;
   setupCommand = "./Setup";
   ghcCommand' = if isGhcjs then "ghcjs" else "ghc";
-  crossPrefix = if (ghc.cross or null) != null then "${ghc.cross.config}-" else "";
+  crossPrefix = if isCross then "${hostPlatform.config}-" else "";
   ghcCommand = "${crossPrefix}${ghcCommand'}";
   ghcCommandCaps= toUpper ghcCommand';
 
@@ -211,7 +218,7 @@ stdenv.mkDerivation ({
     configureFlags="${concatStringsSep " " defaultConfigureFlags} $configureFlags"
 
     # nativePkgs defined in stdenv/setup.hs
-    for p in $nativePkgs; do
+    for p in ${if hostPlatform == buildPlatform then "$nativePkgs" else "$crossPkgs"}; do
       if [ -d "$p/lib/${ghc.name}/package.conf.d" ]; then
         cp -f "$p/lib/${ghc.name}/package.conf.d/"*.conf $packageConfDir/
         continue
@@ -385,4 +392,5 @@ stdenv.mkDerivation ({
 // optionalAttrs (dontStrip)            { inherit dontStrip; }
 // optionalAttrs (hardeningDisable != []) { inherit hardeningDisable; }
 // optionalAttrs (stdenv.isLinux)       { LOCALE_ARCHIVE = "${glibcLocales}/lib/locale/locale-archive"; }
+// optionalAttrs (isCross)              { configurePlatforms = []; }
 )
diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
index cc161e3ca2df..5efb010de73a 100644
--- a/pkgs/development/haskell-modules/make-package-set.nix
+++ b/pkgs/development/haskell-modules/make-package-set.nix
@@ -2,7 +2,9 @@
 # a full package set out of that.
 
 # required dependencies:
-{ pkgs, stdenv, all-cabal-hashes }:
+{ buildPackages, pkgs, stdenv, all-cabal-hashes
+, buildPlatform, hostPlatform
+}:
 
 # arguments:
 #  * ghc package to use
@@ -16,15 +18,16 @@ self: let
   inherit (stdenv.lib) fix' extends makeOverridable;
   inherit (import ./lib.nix { inherit pkgs; }) overrideCabal;
 
+  buildHaskellPackages = if hostPlatform != buildPlatform
+                         then self.ghc.bootPkgs
+                         else self;
+
   mkDerivationImpl = pkgs.callPackage ./generic-builder.nix {
     inherit stdenv;
-    inherit (pkgs) fetchurl pkgconfig glibcLocales coreutils gnugrep gnused;
-    nodejs = pkgs.nodejs-slim;
-    jailbreak-cabal = if (self.ghc.cross or null) != null
-      then self.ghc.bootPkgs.jailbreak-cabal
-      else self.jailbreak-cabal;
+    nodejs = buildPackages.nodejs-slim;
+    inherit (buildHaskellPackages) jailbreak-cabal;
     inherit (self) ghc;
-    hscolour = overrideCabal self.hscolour (drv: {
+    hscolour = overrideCabal buildHaskellPackages.hscolour (drv: {
       isLibrary = false;
       doHaddock = false;
       hyperlinkSource = false;      # Avoid depending on hscolour for this build.
@@ -88,13 +91,13 @@ self: let
   haskellSrc2nix = { name, src, sha256 ? null }:
     let
       sha256Arg = if isNull sha256 then "--sha256=" else ''--sha256="${sha256}"'';
-    in pkgs.stdenv.mkDerivation {
+    in pkgs.buildPackages.stdenv.mkDerivation {
       name = "cabal2nix-${name}";
-      buildInputs = [ pkgs.haskellPackages.cabal2nix ];
+      nativeBuildInputs = [ pkgs.buildPackages.haskellPackages.cabal2nix ];
       preferLocalBuild = true;
       phases = ["installPhase"];
       LANG = "en_US.UTF-8";
-      LOCALE_ARCHIVE = pkgs.lib.optionalString pkgs.stdenv.isLinux "${pkgs.glibcLocales}/lib/locale/locale-archive";
+      LOCALE_ARCHIVE = pkgs.lib.optionalString pkgs.buildPlatform.isLinux "${buildPackages.glibcLocales}/lib/locale/locale-archive";
       installPhase = ''
         export HOME="$TMP"
         mkdir -p "$out"
diff --git a/pkgs/development/haskell-modules/with-packages-wrapper.nix b/pkgs/development/haskell-modules/with-packages-wrapper.nix
index 147a021ff534..8cbc7699a84d 100644
--- a/pkgs/development/haskell-modules/with-packages-wrapper.nix
+++ b/pkgs/development/haskell-modules/with-packages-wrapper.nix
@@ -3,6 +3,7 @@
 , postBuild ? ""
 , haskellPackages
 , ghcLibdir ? null # only used by ghcjs, when resolving plugins
+, buildPlatform, hostPlatform
 }:
 
 assert ghcLibdir != null -> (ghc.isGhcjs or false);
@@ -36,8 +37,8 @@ let
   isHaLVM       = ghc.isHaLVM or false;
   ghc761OrLater = isGhcjs || isHaLVM || lib.versionOlder "7.6.1" ghc.version;
   packageDBFlag = if ghc761OrLater then "--global-package-db" else "--global-conf";
-  ghcCommand'   = if isGhcjs then "ghcjs" else "ghc";
-  crossPrefix = if (ghc.cross or null) != null then "${ghc.cross.config}-" else "";
+  ghcCommand'    = if isGhcjs then "ghcjs" else "ghc";
+  crossPrefix = if buildPlatform != hostPlatform then "${hostPlatform.config}-" else "";
   ghcCommand = "${crossPrefix}${ghcCommand'}";
   ghcCommandCaps= lib.toUpper ghcCommand';
   libDir        = if isHaLVM then "$out/lib/HaLVM-${ghc.version}" else "$out/lib/${ghcCommand}-${ghc.version}";
diff --git a/pkgs/os-specific/darwin/ghc-standalone-archive/default.nix b/pkgs/os-specific/darwin/ghc-standalone-archive/default.nix
index d23328d362e0..95321858fe90 100644
--- a/pkgs/os-specific/darwin/ghc-standalone-archive/default.nix
+++ b/pkgs/os-specific/darwin/ghc-standalone-archive/default.nix
@@ -2,7 +2,7 @@
 { haskellPackages, src, deps ? p : [], name }: let
   inherit (haskellPackages) ghc ghcWithPackages;
   with-env = ghcWithPackages deps;
-  crossPrefix = if (ghc.cross or null) != null then "${ghc.cross.config}-" else "";
+  crossPrefix = if buildPlatform != hostPlatform then "${hostPlatform}-" else "";
   ghcName = "${crossPrefix}ghc";
 in runCommand name { buildInputs = [ with-env cctools ]; } ''
   mkdir -p $out/lib
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 099e45f10226..122ed42e0549 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -1,4 +1,6 @@
-{ pkgs, callPackage, stdenv, buildPlatform, targetPlatform }:
+{ pkgs, buildPackages, callPackage, stdenv
+, buildPlatform, targetPlatform
+}:
 
 let # These are attributes in compiler and packages that don't support integer-simple.
     integerSimpleExcludes = [
@@ -69,17 +71,13 @@ in rec {
       sphinx = pkgs.python27Packages.sphinx;
     };
     ghc821 = callPackage ../development/compilers/ghc/8.2.1.nix rec {
-      bootPkgs = packages.ghc802;
+      bootPkgs = if buildPlatform != targetPlatform then packages.ghc821 else packages.ghc802;
       inherit (bootPkgs) hscolour alex happy;
-      inherit buildPlatform targetPlatform;
       sphinx = pkgs.python3Packages.sphinx;
-      selfPkgs = packages.ghc821;
     };
     ghcHEAD = callPackage ../development/compilers/ghc/head.nix rec {
-      bootPkgs = packages.ghc7103;
+      bootPkgs = if buildPlatform != targetPlatform then packages.ghcHEAD else packages.ghc7103;
       inherit (bootPkgs) alex happy;
-      inherit buildPlatform targetPlatform;
-      selfPkgs = packages.ghcHEAD;
     };
     ghcjs = packages.ghc7103.callPackage ../development/compilers/ghcjs {
       bootPkgs = packages.ghc7103;
@@ -103,19 +101,17 @@ in rec {
 
     # The integer-simple attribute set contains all the GHC compilers
     # build with integer-simple instead of integer-gmp.
-    integer-simple =
-      let integerSimpleGhcNames =
-            pkgs.lib.filter (name: ! builtins.elem name integerSimpleExcludes)
-                            (pkgs.lib.attrNames compiler);
-          integerSimpleGhcs = pkgs.lib.genAttrs integerSimpleGhcNames
-                                (name: compiler."${name}".override { enableIntegerSimple = true; });
-      in pkgs.recurseIntoAttrs (integerSimpleGhcs // {
-           ghcHEAD = integerSimpleGhcs.ghcHEAD.override { selfPkgs = packages.integer-simple.ghcHEAD; };
-         });
-
+    integer-simple = let
+      integerSimpleGhcNames = pkgs.lib.filter
+        (name: ! builtins.elem name integerSimpleExcludes)
+        (pkgs.lib.attrNames compiler);
+    in pkgs.recurseIntoAttrs (pkgs.lib.genAttrs
+      integerSimpleGhcNames
+      (name: compiler."${name}".override { enableIntegerSimple = true; }));
   };
 
-  packages = {
+  # Always get compilers from `buildPackages`
+  packages = let inherit (buildPackages.haskell) compiler; in {
 
     # Support for this compiler is broken, because it can't deal with directory-based package databases.
     # ghc6104 = callPackage ../development/haskell-modules { ghc = compiler.ghc6104; };
@@ -171,15 +167,6 @@ in rec {
       ghc = compiler.ghcHEAD;
       compilerConfig = callPackage ../development/haskell-modules/configuration-ghc-head.nix { };
     };
-    # TODO Support for multiple variants here
-    ghcCross = callPackage ../development/haskell-modules {
-      ghc = compiler.ghcHEAD.crossCompiler;
-      compilerConfig = callPackage ../development/haskell-modules/configuration-ghc-head.nix { };
-    };
-    ghcCross821 = callPackage ../development/haskell-modules {
-      ghc = compiler.ghc821.crossCompiler;
-      compilerConfig = callPackage ../development/haskell-modules/configuration-ghc-8.2.x.nix { };
-    };
     ghcjs = callPackage ../development/haskell-modules {
       ghc = compiler.ghcjs;
       compilerConfig = callPackage ../development/haskell-modules/configuration-ghc-7.10.x.nix { };
@@ -197,16 +184,16 @@ in rec {
 
     # The integer-simple attribute set contains package sets for all the GHC compilers
     # using integer-simple instead of integer-gmp.
-    integer-simple =
-      let integerSimpleGhcNames =
-            pkgs.lib.filter (name: ! builtins.elem name integerSimpleExcludes)
-                            (pkgs.lib.attrNames packages);
-      in pkgs.lib.genAttrs integerSimpleGhcNames (name: packages."${name}".override {
-       ghc = compiler.integer-simple."${name}";
-       overrides = _self : _super : {
-         integer-simple = null;
-         integer-gmp = null;
-       };
+    integer-simple = let
+      integerSimpleGhcNames = pkgs.lib.filter
+        (name: ! builtins.elem name integerSimpleExcludes)
+        (pkgs.lib.attrNames packages);
+    in pkgs.lib.genAttrs integerSimpleGhcNames (name: packages."${name}".override {
+      ghc = compiler.integer-simple."${name}";
+      overrides = _self : _super : {
+        integer-simple = null;
+        integer-gmp = null;
+      };
     });
 
   };
