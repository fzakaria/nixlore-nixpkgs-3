From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] treewide: rework all-packages.nix
Date: Sun, 06 May 2018 20:42:09 +0000
Message-ID: <40047.patch.8a651d3a6672@nixpkgs.nixlore.dev>
In-Reply-To: <40047@nixpkgs.nixlore.dev>
References: <40047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40047/commits/8a651d3a6672cbcf1932e23fc367288e16a8c69c
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds some sections to the top of all-packages.nix. Here is the
full list:

- Standard environment tools - common tools provided by stdenv
- Toolchains - compilers provided by different stdenvs
  - GCC
  - LLVM
- Standard C libraries - libc used by different stdenvs
  - Glibc
  - Musl
- Operating systems - OS specific packages (each now has their own file)
- Compatibility layers - ‘meta’ packages that depend on the host platform

Some things have been reworked to fit into the above framework, but
hopefully this is not a mass rebuild.
---
 pkgs/os-specific/bsd/default.nix              |    5 -
 pkgs/os-specific/darwin/default.nix           |  100 +
 pkgs/os-specific/linux/default.nix            |   14 +
 pkgs/os-specific/windows/default.nix          |   55 +
 .../windows/pthread-w32/default.nix           |    2 +-
 pkgs/test/default.nix                         |   26 +
 pkgs/top-level/aliases.nix                    |    3 +
 pkgs/top-level/all-packages.nix               | 1980 ++++++++---------
 pkgs/top-level/darwin-packages.nix            |   80 -
 9 files changed, 1165 insertions(+), 1100 deletions(-)
 delete mode 100644 pkgs/os-specific/bsd/default.nix
 create mode 100644 pkgs/os-specific/darwin/default.nix
 create mode 100644 pkgs/os-specific/linux/default.nix
 create mode 100644 pkgs/os-specific/windows/default.nix
 create mode 100644 pkgs/test/default.nix
 delete mode 100644 pkgs/top-level/darwin-packages.nix

diff --git a/pkgs/os-specific/bsd/default.nix b/pkgs/os-specific/bsd/default.nix
deleted file mode 100644
index 13159630cef8..000000000000
--- a/pkgs/os-specific/bsd/default.nix
+++ /dev/null
@@ -1,5 +0,0 @@
-{ callPackages }:
-
-rec {
-  netbsd = callPackages ./netbsd {};
-}
diff --git a/pkgs/os-specific/darwin/default.nix b/pkgs/os-specific/darwin/default.nix
new file mode 100644
index 000000000000..3c11634cfb47
--- /dev/null
+++ b/pkgs/os-specific/darwin/default.nix
@@ -0,0 +1,100 @@
+{ buildPackages, pkgs, targetPackages
+, darwin, stdenv, callPackage, callPackages, newScope
+}:
+
+let
+  apple-source-releases = callPackage ./apple-source-releases { };
+in
+
+(apple-source-releases // {
+
+  callPackage = newScope (darwin.apple_sdk.frameworks // darwin);
+
+  apple_sdk = callPackage ./apple-sdk { };
+
+  binutils-unwrapped = callPackage ./binutils {
+    inherit (darwin) cctools;
+    inherit (pkgs) binutils-unwrapped;
+  };
+
+  binutils = pkgs.wrapBintoolsWith {
+    libc =
+      if pkgs.targetPlatform != pkgs.hostPlatform
+      then pkgs.libcCross
+      else pkgs.stdenv.cc.libc;
+    bintools = darwin.binutils-unwrapped;
+  };
+
+  cctools = callPackage ./cctools/port.nix {
+    inherit (darwin) libobjc maloader;
+    stdenv = if stdenv.isDarwin then stdenv else pkgs.libcxxStdenv;
+    libcxxabi = pkgs.libcxxabi;
+    xctoolchain = darwin.xcode.toolchain;
+  };
+
+  cf-private = callPackage ./cf-private {
+    inherit (apple-source-releases) CF;
+    inherit (darwin) osx_private_sdk;
+  };
+
+  DarwinTools = callPackage ./DarwinTools { };
+
+  maloader = callPackage ./maloader {
+    inherit (darwin) opencflite;
+  };
+
+  insert_dylib = callPackage ./insert_dylib { };
+
+  iosSdkPkgs = darwin.callPackage ./ios-sdk-pkgs {
+    buildIosSdk = buildPackages.darwin.iosSdkPkgs.sdk;
+    targetIosSdkPkgs = targetPackages.darwin.iosSdkPkgs;
+    inherit (pkgs.llvmPackages) clang-unwrapped;
+  };
+
+  libobjc = apple-source-releases.objc4;
+
+  lsusb = callPackage ./lsusb { };
+
+  opencflite = callPackage ./opencflite { };
+
+  osx_private_sdk = callPackage ./osx-private-sdk { };
+
+  security_tool = darwin.callPackage ./security-tool {
+    Security-framework = darwin.apple_sdk.frameworks.Security;
+  };
+
+  stubs = callPackages ./stubs { };
+
+  trash = callPackage ./trash { inherit (darwin.apple_sdk) frameworks; };
+
+  usr-include = callPackage ./usr-include { };
+
+  xcode = callPackage ./xcode { };
+
+  CoreSymbolication = callPackage ./CoreSymbolication { };
+
+  swift-corelibs = callPackages ./swift-corelibs { };
+
+  darling = callPackage ./darling/default.nix { };
+
+  duti = callPackage ./duti {};
+
+  ghc-standalone-archive = callPackage ./ghc-standalone-archive { inherit (darwin) cctools; };
+
+  qes = callPackage ./qes {
+    inherit (darwin.apple_sdk.frameworks) Carbon;
+  };
+
+  reattach-to-user-namespace = callPackage ./reattach-to-user-namespace {};
+
+  skhd = callPackage ./skhd {
+    inherit (darwin.apple_sdk.frameworks) Carbon;
+  };
+
+  kwm = callPackage ./kwm { };
+
+  khd = callPackage ./khd {
+    inherit (darwin.apple_sdk.frameworks) Carbon Cocoa;
+  };
+
+})
diff --git a/pkgs/os-specific/linux/default.nix b/pkgs/os-specific/linux/default.nix
new file mode 100644
index 000000000000..f8d78c3b6727
--- /dev/null
+++ b/pkgs/os-specific/linux/default.nix
@@ -0,0 +1,14 @@
+{callPackage}:
+
+{
+  util-linux = callPackage ./util-linux { };
+
+  net-tools = callPackage ./net-tools { };
+
+  procps-ng = callPackage ./procps-ng { };
+
+  quota = callPackage ../../tools/misc/linuxquota { };
+
+  pam = callPackage ./pam { };
+
+}
diff --git a/pkgs/os-specific/windows/default.nix b/pkgs/os-specific/windows/default.nix
new file mode 100644
index 000000000000..ee49cce0a17f
--- /dev/null
+++ b/pkgs/os-specific/windows/default.nix
@@ -0,0 +1,55 @@
+{ callPackage, binutils, gccCrossStageStatic, gccCrossMingw2, buildEnv
+, crossLibcStdenv }:
+
+rec {
+  cygwinSetup = callPackage ./cygwin-setup { };
+
+  jom = callPackage ./jom { };
+
+  w32api = callPackage ./w32api {
+    gccCross = gccCrossStageStatic;
+    binutils = binutils;
+  };
+
+  w32api_headers = w32api.override {
+    onlyHeaders = true;
+  };
+
+  mingw_runtime = callPackage ./mingwrt {
+    gccCross = gccCrossMingw2;
+    binutils = binutils;
+  };
+
+  mingw_runtime_headers = mingw_runtime.override {
+    onlyHeaders = true;
+  };
+
+  mingw_headers1 = buildEnv {
+    name = "mingw-headers-1";
+    paths = [ w32api_headers mingw_runtime_headers ];
+  };
+
+  mingw_headers2 = buildEnv {
+    name = "mingw-headers-2";
+    paths = [ w32api mingw_runtime_headers ];
+  };
+
+  mingw_headers3 = buildEnv {
+    name = "mingw-headers-3";
+    paths = [ w32api mingw_runtime ];
+  };
+
+  mingw_w64 = callPackage ./mingw-w64 {
+    stdenv = crossLibcStdenv;
+  };
+
+  mingw_w64_headers = callPackage ./mingw-w64/headers.nix { };
+
+  mingw_w64_pthreads = callPackage ./mingw-w64/pthreads.nix { };
+
+  pthreads = callPackage ./pthread-w32 {
+    mingw_headers = mingw_headers3;
+  };
+
+  wxMSW = callPackage ./wxMSW-2.8 { };
+}
diff --git a/pkgs/os-specific/windows/pthread-w32/default.nix b/pkgs/os-specific/windows/pthread-w32/default.nix
index f0b6852d5bf9..ff882ccde95a 100644
--- a/pkgs/os-specific/windows/pthread-w32/default.nix
+++ b/pkgs/os-specific/windows/pthread-w32/default.nix
@@ -1,4 +1,4 @@
-{ fetchurl, stdenv, mingw_headers }:
+{ fetchurl, stdenv, mingw_headers, hostPlatform, buildPlatform }:
 
 # This file is tweaked for cross-compilation only.
 assert hostPlatform != buildPlatform;
diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
new file mode 100644
index 000000000000..dff3f70b3345
--- /dev/null
+++ b/pkgs/test/default.nix
@@ -0,0 +1,26 @@
+{callPackage, gccMultiStdenv, clangMultiStdenv
+, gccStdenv, gcc7Stdenv, gcc8Stdenv
+, llvmPackages, llvmPackages_39, llvmPackages_4, llvmPackages_5, llvmPackages_6 }:
+
+{
+  cc-wrapper = callPackage ../test/cc-wrapper { };
+  cc-wrapper-gcc = callPackage ../test/cc-wrapper { stdenv = gccStdenv; };
+  cc-wrapper-gcc7 = callPackage ../test/cc-wrapper { stdenv = gcc7Stdenv; };
+  cc-wrapper-gcc8 = callPackage ../test/cc-wrapper { stdenv = gcc8Stdenv; };
+  cc-wrapper-clang = callPackage ../test/cc-wrapper { stdenv = llvmPackages.stdenv; };
+  cc-wrapper-libcxx = callPackage ../test/cc-wrapper { stdenv = llvmPackages.libcxxStdenv; };
+  cc-wrapper-clang-39 = callPackage ../test/cc-wrapper { stdenv = llvmPackages_39.stdenv; };
+  cc-wrapper-libcxx-39 = callPackage ../test/cc-wrapper { stdenv = llvmPackages_39.libcxxStdenv; };
+  cc-wrapper-clang-4 = callPackage ../test/cc-wrapper { stdenv = llvmPackages_4.stdenv; };
+  cc-wrapper-libcxx-4 = callPackage ../test/cc-wrapper { stdenv = llvmPackages_4.libcxxStdenv; };
+  cc-wrapper-clang-5 = callPackage ../test/cc-wrapper { stdenv = llvmPackages_5.stdenv; };
+  cc-wrapper-libcxx-5 = callPackage ../test/cc-wrapper { stdenv = llvmPackages_5.libcxxStdenv; };
+  cc-wrapper-clang-6 = callPackage ../test/cc-wrapper { stdenv = llvmPackages_6.stdenv; };
+  cc-wrapper-libcxx-6 = callPackage ../test/cc-wrapper { stdenv = llvmPackages_6.libcxxStdenv; };
+  stdenv-inputs = callPackage ../test/stdenv-inputs { };
+
+  cc-multilib-gcc = callPackage ../test/cc-wrapper/multilib.nix { stdenv = gccMultiStdenv; };
+  cc-multilib-clang = callPackage ../test/cc-wrapper/multilib.nix { stdenv = clangMultiStdenv; };
+
+  macOSSierraShared = callPackage ../test/macos-sierra-shared {};
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8b0812f8305d..58ed3ada893d 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -117,9 +117,12 @@ mapAliases (rec {
   libgumbo = gumbo; # added 2018-01-21
   libintlOrEmpty = stdenv.lib.optional (!stdenv.isLinux || hostPlatform.libc != "glibc") gettext; # added 2018-03-14
   libjson_rpc_cpp = libjson-rpc-cpp; # added 2017-02-28
+  libiconvReal = glibiconv; # added 2018-05-06
   libmysql = mysql.connector-c; # added # 2017-12-28, this was a misnomer refering to libmysqlclient
   libtidy = html-tidy;  # added 2014-12-21
   links = links2; # added 2016-01-31
+  linux-pam = linux.pam; # added 2018-05-06
+  linuxquota = linux.quota; # added 2018-05-06
   lttngTools = lttng-tools;  # added 2014-07-31
   lttngUst = lttng-ust;  # added 2014-07-31
   lua5_sec = luaPackages.luasec; # added 2017-05-02
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 51644f7e3215..5064d7aba3c0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -61,6 +61,9 @@ with pkgs;
     by Hydra.
   '';
 
+  # All of the tests in Nixpkgs
+  tests = recurseIntoAttrs (callPackages ../test { });
+
   ### Nixpkgs maintainer tools
 
   nix-generate-from-cpan = callPackage ../../maintainers/scripts/nix-generate-from-cpan.nix { };
@@ -69,140 +72,878 @@ with pkgs;
 
   common-updater-scripts = callPackage ../common-updater/scripts.nix { };
 
-  ### BUILD SUPPORT
+  ### STANDARD ENVIRONMENT TOOLS
+  ###
+  ### Each of the below is implicitly depended on when you call
+  ### stdenv.mkDerivation. You do not need to specify them as
+  ### buildInputs. Note that since these are all part of the stdenv,
+  ### any changes to them will impact every other package in
+  ### all-packages.nix. Handle with care.
+  ###
+  ### The full list is set at pkgs/stdenv/common-path.nix and includes
+  ### the following:
+  ###
+  ###  coreutils
+  ###  findutils
+  ###  diffutils
+  ###  gnused
+  ###  gnugrep
+  ###  gawk
+  ###  gnutar
+  ###  gzip
+  ###  bzip2
+  ###  gnumake
+  ###  bash
+  ###  gnupatch
+  ###  xz
 
-  autoreconfHook = makeSetupHook
-    { deps = [ autoconf automake gettext libtool ]; }
-    ../build-support/setup-hooks/autoreconf.sh;
+  coreutils = callPackage ../tools/misc/coreutils {
+    aclSupport = stdenv.isLinux;
+    attrSupport = stdenv.isLinux;
+  };
 
-  autoreconfHook264 = makeSetupHook
-    { deps = [ autoconf264 automake111x gettext libtool ]; }
-    ../build-support/setup-hooks/autoreconf.sh;
+  coreutils-prefixed = coreutils.override { withPrefix = true; singleBinary = false; };
 
-  autoPatchelfHook = makeSetupHook
-    { name = "auto-patchelf-hook"; deps = [ file ]; }
-    ../build-support/setup-hooks/auto-patchelf.sh;
+  findutils = callPackage ../tools/misc/findutils { };
 
-  ensureNewerSourcesHook = { year }: makeSetupHook {}
-    (writeScript "ensure-newer-sources-hook.sh" ''
-      postUnpackHooks+=(_ensureNewerSources)
-      _ensureNewerSources() {
-        '${findutils}/bin/find' "$sourceRoot" \
-          '!' -newermt '${year}-01-01' -exec touch -h -d '${year}-01-02' '{}' '+'
-      }
-    '');
+  diffutils = callPackage ../tools/text/diffutils { };
 
-  # Zip file format only allows times after year 1980, which makes e.g. Python wheel building fail with:
-  # ValueError: ZIP does not support timestamps before 1980
-  ensureNewerSourcesForZipFilesHook = ensureNewerSourcesHook { year = "1980"; };
+  gnused = callPackage ../tools/text/gnused { };
+  # This is an easy work-around for [:space:] problems.
+  gnused_422 = callPackage ../tools/text/gnused/422.nix { };
 
-  updateAutotoolsGnuConfigScriptsHook = makeSetupHook
-    { substitutions = { gnu_config = gnu-config;}; }
-    ../build-support/setup-hooks/update-autotools-gnu-config-scripts.sh;
+  gnugrep = callPackage ../tools/text/gnugrep { };
 
-  gogUnpackHook = makeSetupHook {
-    name = "gog-unpack-hook";
-    deps = [ innoextract file-rename ]; }
-    ../build-support/setup-hooks/gog-unpack.sh;
+  gawk = callPackage ../tools/text/gawk {
+    inherit (darwin) locale;
+  };
 
-  buildEnv = callPackage ../build-support/buildenv { }; # not actually a package
+  gawkInteractive = appendToName "interactive"
+    (gawk.override { interactive = true; });
 
-  buildFHSUserEnv = callPackage ../build-support/build-fhs-userenv { };
+  gnutar = callPackage ../tools/archivers/gnutar { };
 
-  buildMaven = callPackage ../build-support/build-maven.nix {};
+  gzip = callPackage ../tools/compression/gzip { };
 
-  castxml = callPackage ../development/tools/castxml { };
+  bzip2 = callPackage ../tools/compression/bzip2 { };
 
-  cmark = callPackage ../development/libraries/cmark { };
+  gnumake382 = callPackage ../development/tools/build-managers/gnumake/3.82 { };
+  gnumake3 = gnumake382;
+  gnumake42 = callPackage ../development/tools/build-managers/gnumake/4.2 { };
+  gnumake = gnumake42;
 
-  dhallToNix = callPackage ../build-support/dhall-to-nix.nix {
-    inherit dhall-nix;
-  };
+  runtimeShell = "${runtimeShellPackage}/bin/bash";
+  runtimeShellPackage = bash;
 
-  diffPlugins = (callPackage ../build-support/plugins.nix {}).diffPlugins;
+  bash = lowPrio (callPackage ../shells/bash/4.4.nix { });
 
-  dieHook = makeSetupHook {} ../build-support/setup-hooks/die.sh;
+  # WARNING: this attribute is used by nix-shell so it shouldn't be removed/renamed
+  bashInteractive = bash.override {
+    interactive = true;
+  };
 
-  digitalbitbox = libsForQt5.callPackage ../applications/misc/digitalbitbox { };
+  gnupatch = callPackage ../tools/text/gnupatch { };
+  patch = gnupatch;
 
-  # go 1.9 pin until https://github.com/moby/moby/pull/35739
-  dockerTools = callPackage ../build-support/docker { go = go_1_9; };
+  xz = callPackage ../tools/compression/xz { };
+  lzma = xz;
 
-  docker_compose = pythonPackages.docker_compose;
+  ### TOOLCHAINS
+  ###
+  ### We currently support 2 toolchains that are used to compile
+  ### Nixpkgs. They are GCC for Linux & LLVM for macOS.
 
-  docker-ls = callPackage ../tools/misc/docker-ls { };
+  wrapCCWith = { name ? "", cc, bintools, libc, extraBuildCommands ? "" }:
+      ccWrapperFun rec {
+    nativeTools = targetPlatform == hostPlatform && stdenv.cc.nativeTools or false;
+    nativeLibc = targetPlatform == hostPlatform && stdenv.cc.nativeLibc or false;
+    nativePrefix = stdenv.cc.nativePrefix or "";
+    noLibc = !nativeLibc && (libc == null);
 
-  dotfiles = callPackage ../applications/misc/dotfiles { };
+    isGNU = cc.isGNU or false;
+    isClang = cc.isClang or false;
 
-  dotnetenv = callPackage ../build-support/dotnetenv {
-    dotnetfx = dotnetfx40;
+    inherit name cc bintools libc extraBuildCommands;
   };
 
-  dotnetbuildhelpers = callPackage ../build-support/dotnetbuildhelpers { };
-
-  dotnet-sdk = callPackage ../development/compilers/dotnet/sdk/default.nix { };
+  ccWrapperFun = callPackage ../build-support/cc-wrapper;
+  bintoolsWrapperFun = callPackage ../build-support/bintools-wrapper;
 
-  dispad = callPackage ../tools/X11/dispad { };
+  wrapCC = cc: wrapCCWith {
+    name = lib.optionalString (targetPlatform != hostPlatform) "gcc-cross-wrapper";
+    inherit cc;
+    # This should be the only bintools runtime dep with this sort of logic. The
+    # Others should instead delegate to the next stage's choice with
+    # `targetPackages.stdenv.cc.bintools`. This one is different just to
+    # provide the default choice, avoiding infinite recursion.
+    bintools = if targetPlatform.isDarwin then darwin.binutils else binutils;
+    libc = if targetPlatform != hostPlatform then libcCross else stdenv.cc.libc;
+  };
 
-  dump1090 = callPackage ../applications/misc/dump1090 { };
+  wrapBintoolsWith = { bintools, libc, extraBuildCommands ? "" }: bintoolsWrapperFun {
+    nativeTools = targetPlatform == hostPlatform && stdenv.cc.nativeTools or false;
+    nativeLibc = targetPlatform == hostPlatform && stdenv.cc.nativeLibc or false;
+    nativePrefix = stdenv.cc.nativePrefix or "";
 
-  ebook2cw = callPackage ../applications/misc/ebook2cw { };
+    noLibc = (libc == null);
 
-  vsenv = callPackage ../build-support/vsenv {
-    vs = vs90wrapper;
+    inherit bintools libc extraBuildCommands;
   };
 
-  fetchbower = callPackage ../build-support/fetchbower {
-    inherit (nodePackages) bower2nix;
+  wrapCCMulti = cc:
+    if system == "x86_64-linux" then let
+      # Binutils with glibc multi
+      bintools = cc.bintools.override {
+        libc = glibc_multi;
+      };
+    in lowPrio (wrapCCWith {
+      cc = cc.cc.override {
+        stdenv = overrideCC stdenv (wrapCCWith {
+          cc = cc.cc;
+          inherit bintools;
+          libc = glibc_multi;
+        });
+        profiledCompiler = false;
+        enableMultilib = true;
+      };
+      libc = glibc_multi;
+      inherit bintools;
+      extraBuildCommands = ''
+        echo "dontMoveLib64=1" >> $out/nix-support/setup-hook
+      '';
+  }) else throw "Multilib ${cc.name} not supported on ‘${system}’";
+
+  binutils-unwrapped = callPackage ../development/tools/misc/binutils {
+    # FHS sys dirs presumably only have stuff for the build platform
+    noSysDirs = (targetPlatform != buildPlatform) || noSysDirs;
+  };
+  binutils = wrapBintoolsWith {
+    libc = if targetPlatform != hostPlatform then libcCross else stdenv.cc.libc;
+    bintools = binutils-unwrapped;
   };
+  binutils_nogold = lowPrio (wrapBintoolsWith {
+    libc = if targetPlatform != hostPlatform then libcCross else stdenv.cc.libc;
+    bintools = binutils-unwrapped.override {
+      gold = false;
+    };
+  });
 
-  fetchbzr = callPackage ../build-support/fetchbzr { };
+  #### GCC: GNU C Compiler
+  ####
+  #### This is the original Nix toolchain. It is used as the default
+  #### for Linux & MingW. You can force it to be used by other systems
+  #### with the attribute ‘gccStdenv’.
 
-  fetchcvs = callPackage ../build-support/fetchcvs { };
+  gcc = gcc7;
+  gcc-unwrapped = gcc.cc;
+  gccFun = callPackage ../development/compilers/gcc/7;
 
-  fetchdarcs = callPackage ../build-support/fetchdarcs { };
+  gccStdenv = if stdenv.cc.isGNU then stdenv else stdenv.override {
+    allowedRequisites = null;
+    cc = gcc;
+    # Remove libcxx/libcxxabi, and add clang for AS if on darwin (it uses
+    # clang's internal assembler).
+    extraBuildInputs = lib.optional hostPlatform.isDarwin clang.cc;
+  };
 
-  fetchdocker = callPackage ../build-support/fetchdocker { };
+  gcc7Stdenv = overrideCC gccStdenv gcc7;
+  gcc8Stdenv = overrideCC gccStdenv gcc8;
 
-  fetchDockerConfig = callPackage ../build-support/fetchdocker/fetchDockerConfig.nix { };
+  gcc_multi = wrapCCMulti gcc;
 
-  fetchDockerLayer = callPackage ../build-support/fetchdocker/fetchDockerLayer.nix { };
+  gccMultiStdenv = overrideCC stdenv gcc_multi;
+  clangMultiStdenv = overrideCC stdenv clang_multi;
+  multiStdenv = if stdenv.cc.isClang then clangMultiStdenv else gccMultiStdenv;
 
-  fetchfossil = callPackage ../build-support/fetchfossil { };
+  gcc_debug = lowPrio (wrapCC (gcc.cc.override {
+    stripped = false;
+  }));
 
-  fetchgit = callPackage ../build-support/fetchgit {
-    git = gitMinimal;
-  };
+  libstdcxxHook = makeSetupHook
+    { substitutions = { gcc = gcc-unwrapped; }; }
+    ../development/compilers/gcc/libstdc++-hook.sh;
 
-  fetchgitPrivate = callPackage ../build-support/fetchgit/private.nix { };
+  # The GCC used to build libc for the target platform. Normal gccs will be
+  # built with, and use, that cross-compiled libc.
+  gccCrossStageStatic = assert targetPlatform != buildPlatform; let
+    libcCross1 =
+      if targetPlatform.libc == "msvcrt" then targetPackages.windows.mingw_w64_headers
+      else if targetPlatform.libc == "libSystem" then darwin.xcode
+      else if targetPlatform.libc == "musl" then musl
+      else null;
+    binutils1 = wrapBintoolsWith {
+      bintools = binutils-unwrapped;
+      libc = libcCross1;
+    };
+    in wrapCCWith {
+      cc = gccFun {
+        # copy-pasted
+        inherit noSysDirs;
+        # PGO seems to speed up compilation by gcc by ~10%, see #445 discussion
+        profiledCompiler = with stdenv; (!isDarwin && (isi686 || isx86_64));
+        isl = if !stdenv.isDarwin then isl_0_17 else null;
 
-  fetchgitLocal = callPackage ../build-support/fetchgitlocal { };
+        # just for stage static
+        crossStageStatic = true;
+        langCC = false;
+        libcCross = libcCross1;
+        targetPackages.stdenv.cc.bintools = binutils1;
+        enableShared = false;
+      };
+      bintools = binutils1;
+      libc = libcCross1;
+  };
 
-  fetchmtn = callPackage ../build-support/fetchmtn (config.fetchmtn or {});
+  # Only needed for mingw builds
+  gccCrossMingw2 = assert targetPlatform != buildPlatform; wrapCCWith {
+    name = "gcc-cross-wrapper";
+    cc = gccCrossStageStatic.gcc;
+    libc = windows.mingw_headers2;
+    inherit binutils;
+  };
 
-  fetchMavenArtifact = callPackage ../build-support/fetchmavenartifact { };
+  gcc48 = lowPrio (wrapCC (callPackage ../development/compilers/gcc/4.8 {
+    inherit noSysDirs;
 
-  graph-easy = callPackage ../tools/graphics/graph-easy { };
+    # PGO seems to speed up compilation by gcc by ~10%, see #445 discussion
+    profiledCompiler = with stdenv; (!isSunOS && !isDarwin && (isi686 || isx86_64));
 
-  packer = callPackage ../development/tools/packer { };
+    libcCross = if targetPlatform != buildPlatform then libcCross else null;
 
-  mht2htm = callPackage ../tools/misc/mht2htm { };
+    isl = if !stdenv.isDarwin then isl_0_14 else null;
+    cloog = if !stdenv.isDarwin then cloog else null;
+    texinfo = texinfo5; # doesn't validate since 6.1 -> 6.3 bump
+  }));
 
-  fetchpatch = callPackage ../build-support/fetchpatch { };
+  gcc49 = lowPrio (wrapCC (callPackage ../development/compilers/gcc/4.9 {
+    inherit noSysDirs;
 
-  fetchs3 = callPackage ../build-support/fetchs3 { };
+    # PGO seems to speed up compilation by gcc by ~10%, see #445 discussion
+    profiledCompiler = with stdenv; (!isDarwin && (isi686 || isx86_64));
 
-  fetchsvn = callPackage ../build-support/fetchsvn {
-    sshSupport = true;
-  };
+    libcCross = if targetPlatform != buildPlatform then libcCross else null;
 
-  fetchsvnrevision = import ../build-support/fetchsvnrevision runCommand subversion;
+    isl = if !stdenv.isDarwin then isl_0_11 else null;
 
-  fetchsvnssh = callPackage ../build-support/fetchsvnssh {
-    sshSupport = true;
-  };
+    cloog = if !stdenv.isDarwin then cloog_0_18_0 else null;
+  }));
 
-  fetchhg = callPackage ../build-support/fetchhg { };
+  gcc5 = lowPrio (wrapCC (callPackage ../development/compilers/gcc/5 {
+    inherit noSysDirs;
+
+    # PGO seems to speed up compilation by gcc by ~10%, see #445 discussion
+    profiledCompiler = with stdenv; (!isDarwin && (isi686 || isx86_64));
+
+    libcCross = if targetPlatform != buildPlatform then libcCross else null;
+
+    isl = if !stdenv.isDarwin then isl_0_14 else null;
+  }));
+
+  gcc6 = lowPrio (wrapCC (callPackage ../development/compilers/gcc/6 {
+    inherit noSysDirs;
+
+    # PGO seems to speed up compilation by gcc by ~10%, see #445 discussion
+    profiledCompiler = with stdenv; (!isDarwin && (isi686 || isx86_64));
+
+    libcCross = if targetPlatform != buildPlatform then libcCross else null;
+
+    isl = if !stdenv.isDarwin then isl_0_14 else null;
+  }));
+
+  gcc7 = lowPrio (wrapCC (callPackage ../development/compilers/gcc/7 {
+    inherit noSysDirs;
+
+    # PGO seems to speed up compilation by gcc by ~10%, see #445 discussion
+    profiledCompiler = with stdenv; (!isDarwin && (isi686 || isx86_64));
+
+    libcCross = if targetPlatform != buildPlatform then libcCross else null;
+
+    isl = if !stdenv.isDarwin then isl_0_17 else null;
+  }));
+
+  gcc8 = lowPrio (wrapCC (callPackage ../development/compilers/gcc/8 {
+    inherit noSysDirs;
+
+    # PGO seems to speed up compilation by gcc by ~10%, see #445 discussion
+    profiledCompiler = with stdenv; (!isDarwin && (isi686 || isx86_64));
+
+    libcCross = if targetPlatform != buildPlatform then libcCross else null;
+
+    isl = if !stdenv.isDarwin then isl_0_17 else null;
+  }));
+
+  gcc-snapshot = lowPrio (wrapCC (callPackage ../development/compilers/gcc/snapshot {
+    inherit noSysDirs;
+
+    # PGO seems to speed up compilation by gcc by ~10%, see #445 discussion
+    profiledCompiler = with stdenv; (!isDarwin && (isi686 || isx86_64));
+
+    libcCross = if targetPlatform != buildPlatform then libcCross else null;
+
+    isl = isl_0_17;
+  }));
+
+  gfortran = gfortran7;
+
+  gfortran48 = wrapCC (gcc48.cc.override {
+    name = "gfortran";
+    langFortran = true;
+    langCC = false;
+    langC = false;
+    profiledCompiler = false;
+  });
+
+  gfortran49 = wrapCC (gcc49.cc.override {
+    name = "gfortran";
+    langFortran = true;
+    langCC = false;
+    langC = false;
+    profiledCompiler = false;
+  });
+
+  gfortran5 = wrapCC (gcc5.cc.override {
+    name = "gfortran";
+    langFortran = true;
+    langCC = false;
+    langC = false;
+    profiledCompiler = false;
+  });
+
+  gfortran6 = wrapCC (gcc6.cc.override {
+    name = "gfortran";
+    langFortran = true;
+    langCC = false;
+    langC = false;
+    profiledCompiler = false;
+  });
+
+  gfortran7 = wrapCC (gcc7.cc.override {
+    name = "gfortran";
+    langFortran = true;
+    langCC = false;
+    langC = false;
+    profiledCompiler = false;
+  });
+
+  gcj = gcj6;
+  gcj6 = wrapCC (gcc6.cc.override {
+    name = "gcj";
+    langJava = true;
+    langFortran = false;
+    langCC = false;
+    langC = false;
+    profiledCompiler = false;
+    inherit zip unzip zlib boehmgc gettext pkgconfig perl;
+    inherit (gnome2) libart_lgpl;
+  });
+
+  gccgo = gccgo6;
+  gccgo6 = wrapCC (gcc6.cc.override {
+    name = "gccgo6";
+    langCC = true; #required for go.
+    langC = true;
+    langGo = true;
+    profiledCompiler = false;
+  });
+
+  #### LLVM
+  ####
+  #### This is the toolchain used by default for the Darwin/macOS
+  #### standard environment. You can force it to be used on other
+  #### systems by using ‘clangStdenv’.
+
+  llvmPackages = recurseIntoAttrs llvmPackages_5;
+
+  llvmPackagesSelf = llvmPackages_34.override {
+    stdenv = libcxxStdenv;
+  };
+
+  llvmPackages_34 = callPackage ../development/compilers/llvm/3.4 ({
+    isl = isl_0_12;
+  } // stdenv.lib.optionalAttrs (stdenv.cc.isGNU && stdenv.hostPlatform.isi686) {
+    stdenv = overrideCC stdenv gcc6;
+  });
+
+  llvmPackages_35 = callPackage ../development/compilers/llvm/3.5 ({
+    isl = isl_0_14;
+  } // stdenv.lib.optionalAttrs (stdenv.cc.isGNU && stdenv.hostPlatform.isi686) {
+    stdenv = overrideCC stdenv gcc6;
+  });
+
+  llvmPackages_37 = callPackage ../development/compilers/llvm/3.7 ({
+    inherit (stdenvAdapters) overrideCC;
+  } // stdenv.lib.optionalAttrs (stdenv.cc.isGNU && stdenv.hostPlatform.isi686) {
+    stdenv = overrideCC stdenv gcc6;
+  });
+
+  llvmPackages_38 = callPackage ../development/compilers/llvm/3.8 ({
+    inherit (stdenvAdapters) overrideCC;
+  } // stdenv.lib.optionalAttrs (stdenv.cc.isGNU && stdenv.hostPlatform.isi686) {
+    stdenv = overrideCC stdenv gcc6;
+  });
+
+  llvmPackages_39 = callPackage ../development/compilers/llvm/3.9 ({
+    inherit (stdenvAdapters) overrideCC;
+  } // stdenv.lib.optionalAttrs (stdenv.cc.isGNU && stdenv.hostPlatform.isi686) {
+    stdenv = overrideCC stdenv gcc6;
+  });
+
+  llvmPackages_4 = callPackage ../development/compilers/llvm/4 ({
+    inherit (stdenvAdapters) overrideCC;
+  } // stdenv.lib.optionalAttrs (stdenv.cc.isGNU && stdenv.hostPlatform.isi686) {
+    stdenv = overrideCC stdenv gcc6;
+  });
+
+  llvmPackages_5 = callPackage ../development/compilers/llvm/5 ({
+    inherit (stdenvAdapters) overrideCC;
+  } // stdenv.lib.optionalAttrs stdenv.isDarwin {
+    cmake = cmake.override {
+      isBootstrap = true;
+      majorVersion = "3.9"; # 3.10.2: 'ApplicationServices/ApplicationServices.h' file not found
+    };
+    libxml2 = libxml2.override { pythonSupport = false; };
+    python2 = callPackage ../development/interpreters/python/cpython/2.7/boot.nix { inherit (darwin) CF configd; };
+  } // stdenv.lib.optionalAttrs (stdenv.cc.isGNU && stdenv.hostPlatform.isi686) {
+    stdenv = overrideCC stdenv gcc6; # with gcc-7: undefined reference to `__divmoddi4'
+  });
+
+  llvmPackages_6 = callPackage ../development/compilers/llvm/6 ({
+    inherit (stdenvAdapters) overrideCC;
+  } // stdenv.lib.optionalAttrs (stdenv.cc.isGNU && stdenv.hostPlatform.isi686) {
+    stdenv = overrideCC stdenv gcc6; # with gcc-7: undefined reference to `__divmoddi4'
+  });
+
+  clang = llvmPackages.clang;
+
+  clang-sierraHack = clang.override {
+    name = "clang-wrapper-with-reexport-hack";
+    bintools = darwin.binutils.override {
+      useMacosReexportHack = true;
+      bintools = darwin.binutils.bintools.override {
+        cctools = darwin.cctools.override {
+          enableDumpNormalizedLibArgs = true;
+        };
+      };
+    };
+  };
+
+  clang_6  = llvmPackages_6.clang;
+  clang_5  = llvmPackages_5.clang;
+  clang_4  = llvmPackages_4.clang;
+  clang_39 = llvmPackages_39.clang;
+  clang_38 = llvmPackages_38.clang;
+  clang_37 = llvmPackages_37.clang;
+  clang_35 = wrapCC llvmPackages_35.clang;
+  clang_34 = wrapCC llvmPackages_34.clang;
+  lld = llvmPackages.lld;
+  lld_4 = llvmPackages_4.lld;
+  lld_5 = llvmPackages_5.lld;
+  lld_6 = llvmPackages_6.lld;
+
+  lldb = llvmPackages.lldb;
+  lldb_4 = llvmPackages_4.lldb;
+  lldb_5 = llvmPackages_5.lldb;
+  lldb_6 = llvmPackages_6.lldb;
+
+  llvm = llvmPackages.llvm;
+
+  llvm_6  = llvmPackages_6.llvm;
+  llvm_5  = llvmPackages_5.llvm;
+  llvm_4  = llvmPackages_4.llvm;
+  llvm_39 = llvmPackages_39.llvm;
+  llvm_38 = llvmPackages_38.llvm;
+  llvm_37 = llvmPackages_37.llvm;
+  llvm_35 = llvmPackages_35.llvm;
+  llvm_34 = llvmPackages_34.llvm;
+
+  libcxx = llvmPackages.libcxx;
+  libcxxabi = llvmPackages.libcxxabi;
+
+  clang-tools = callPackage ../development/tools/clang-tools { };
+
+  clang-analyzer = callPackage ../development/tools/analysis/clang-analyzer { };
+
+  clangSelf = clangWrapSelf llvmPackagesSelf.clang;
+
+  wrapClangMulti = clang:
+    if system == "x86_64-linux" then
+      callPackage ../development/compilers/llvm/multi.nix {
+        inherit clang;
+        gcc32 = pkgsi686Linux.gcc;
+        gcc64 = pkgs.gcc;
+      }
+    else throw "Multilib ${clang.cc.name} not supported on '${system}'";
+
+  clang_multi = wrapClangMulti clang;
+
+  clangWrapSelf = build: ccWrapperFun {
+    cc = build;
+    isClang = true;
+    inherit stdenvNoCC;
+    inherit (targetPackages.stdenv.cc) bintools libc;
+    extraPackages = [ libcxx libcxxabi ];
+    nativeTools = false;
+    nativeLibc = false;
+  };
+
+  #Use this instead of stdenv to build with clang
+  clangStdenv = if stdenv.cc.isClang then stdenv else lowPrio llvmPackages.stdenv;
+  clang-sierraHack-stdenv = overrideCC stdenv clang-sierraHack;
+  libcxxStdenv = if stdenv.isDarwin then stdenv else lowPrio llvmPackages.libcxxStdenv;
+
+  ### Standard C Libraries
+  ###
+  ### These are the standard C libraries commonly referred to as
+  ### ‘libc’. Currently we use Glibc by default on Linux & libSystem
+  ### by default on macOS. Musl support is also available for Linux.
+
+  # We can choose:
+  libcCrossChooser = name:
+    # libc is hackily often used from the previous stage. This `or`
+    # hack fixes the hack, *sigh*.
+    /**/ if name == "glibc" then targetPackages.glibcCross or glibcCross
+    else if name == "bionic" then targetPackages.bionic
+    else if name == "uclibc" then uclibcCross
+    else if name == "musl" then targetPackages.muslCross or muslCross
+    else if name == "msvcrt" then targetPackages.windows.mingw_w64 or windows.mingw_w64
+    else if targetPlatform.useiOSPrebuilt then targetPackages.iosSdkPkgs.libraries
+    else if name == "libSystem" then darwin.xcode
+    else throw "Unknown libc";
+
+  libcCross = assert targetPlatform != buildPlatform; libcCrossChooser targetPlatform.libc;
+
+  # Can't just overrideCC, because then the stdenv-cross mkDerivation will be
+  # thrown away. TODO: find a better solution for this.
+  crossLibcStdenv = buildPackages.makeStdenvCross {
+    inherit (buildPackages.buildPackages) stdenv;
+    inherit buildPlatform hostPlatform targetPlatform;
+    cc = buildPackages.gccCrossStageStatic;
+  };
+
+  #### Glibc
+
+  glibc = callPackage ../development/libraries/glibc {
+    installLocales = config.glibc.locales or false;
+  };
+
+  glibc_memusage = callPackage ../development/libraries/glibc {
+    installLocales = false;
+    withGd = true;
+  };
+
+  # Being redundant to avoid cycles on boot. TODO: find a better way
+  glibcCross = callPackage ../development/libraries/glibc {
+    installLocales = config.glibc.locales or false;
+    stdenv = crossLibcStdenv;
+  };
+
+  # Only supported on Linux, using glibc
+  glibcLocales = callPackage ../development/libraries/glibc/locales.nix { };
+
+  glibcInfo = callPackage ../development/libraries/glibc/info.nix { };
+
+  glibc_multi = callPackage ../development/libraries/glibc/multi.nix {
+    glibc32 = pkgsi686Linux.glibc;
+  };
+
+  #### Musl
+
+  muslCross = musl.override {
+    stdenv = crossLibcStdenv;
+  };
+
+  musl = callPackage ../os-specific/linux/musl { };
+  musl-fts = callPackage ../os-specific/linux/musl/fts.nix { };
+  musl-getconf = callPackage ../os-specific/linux/musl/getconf.nix { };
+  musl-getent = callPackage ../os-specific/linux/musl/getent.nix { };
+
+  ### OPERATING SYSTEMS
+
+  netbsd = recurseIntoAttrs (callPackages ../os-specific/bsd/netbsd {});
+  windows = recurseIntoAttrs (callPackages ../os-specific/windows {});
+  gnu = recurseIntoAttrs (callPackage ../os-specific/gnu { inherit platform; });
+  darwin = callPackage ../os-specific/darwin {};
+  linux = callPackages ../os-specific/linux {};
+
+  ### COMPATIBILITY LAYERS
+  ###
+  ### These are attribute that have a compatibility layer. This means
+  ### that you will get a different package depending on your host
+  ### operating system. For instance, if your package needs the
+  ### ‘hexdump’ command, on Linux it will be provided by utillinux &
+  ### on macOS it will be provided shell_cmds. Referring to these
+  ### directly is almost always preferred because it is more portable
+  ### than referring to just the Linux version or just the macOS
+  ### version.
+
+  unixtools = recurseIntoAttrs (callPackages ./unix-tools.nix { });
+  inherit (unixtools) hexdump ps logger eject umount
+                      mount wall hostname more sysctl;
+
+  # GNU libc provides libiconv so systems with glibc don't need to build
+  # libiconv separately. Additionally, Apple forked/repackaged libiconv so we
+  # use that instead of the vanilla version on that OS.
+  #
+  # We also provide `glibiconv`, which will always be a standalone libiconv,
+  # just in case you want it regardless of platform.
+  libiconv =
+    if (hostPlatform.libc == "glibc" || hostPlatform.libc == "musl")
+      then glibcIconv (if hostPlatform != buildPlatform
+                       then libcCross
+                       else stdenv.cc.libc)
+    else if hostPlatform.isDarwin
+      then darwin.libiconv
+    else glibiconv;
+
+  glibcIconv = libc: let
+    inherit (builtins.parseDrvName libc.name) name version;
+    libcDev = lib.getDev libc;
+  in runCommand "${name}-iconv-${version}" {} ''
+    mkdir -p $out/include
+    ln -sv ${libcDev}/include/iconv.h $out/include
+  '';
+
+  # On non-GNU systems we need GNU Gettext for libintl.
+  libintl = if hostPlatform.libc != "glibc" then gettext else null;
+
+  utillinux = if stdenv.isLinux then linux.util-linux
+              else unixtools.utillinux;
+
+  utillinuxCurses = utillinux;
+
+  utillinuxMinimal = if stdenv.isLinux then appendToName "minimal" (utillinux.override {
+    minimal = true;
+    ncurses = null;
+    perl = null;
+    systemd = null;
+  }) else utillinux;
+
+  nettools = if stdenv.isLinux then linux.net-tools
+             else unixtools.nettools;
+
+  procps-ng = if stdenv.isLinux then linux.procps-ng
+              else unixtools.procps;
+  procps = procps-ng;
+
+  quota = if stdenv.isLinux then linux.quota else unixtools.quota;
+
+  # See https://github.com/NixOS/nixpkgs/issues/15849. I'm switching on isLinux because
+  # it looks like gnulib is broken on non-linux, so it seems likely that this would cause
+  # trouble on bsd and/or cygwin as well.
+  man = if stdenv.isLinux then man-db else man-old;
+
+  pam = if stdenv.isLinux then linux.pam else openpam;
+
+  pth = if stdenv.hostPlatform.isMusl then npth else gnupth;
+
+  libelf = if stdenv.isFreeBSD
+           then callPackage ../development/libraries/libelf-freebsd { }
+           else callPackage ../development/libraries/libelf { };
+
+  libuuid =
+    if targetPlatform != buildPlatform && targetPlatform.config == "i586-pc-gnu"
+    then (utillinuxMinimal // {
+      crossDrv = lib.overrideDerivation utillinuxMinimal.crossDrv (args: {
+        # `libblkid' fails to build on GNU/Hurd.
+        configureFlags = args.configureFlags
+          + " --disable-libblkid --disable-mount --disable-libmount"
+          + " --disable-fsck --enable-static --disable-partx";
+        doCheck = false;
+        CPPFLAGS =                    # ugly hack for ugly software!
+          lib.concatStringsSep " "
+            (map (v: "-D${v}=4096")
+                 [ "PATH_MAX" "MAXPATHLEN" "MAXHOSTNAMELEN" ]);
+      });
+    })
+    else if stdenv.isLinux
+    then utillinuxMinimal
+    else null;
+
+  ## libGL/libGLU/Mesa stuff
+  # Default libGL implementation, should provide headers and libGL.so/libEGL.so/... to link agains them
+  libGL = libGLDarwinOr mesa_noglu.stubs;
+
+  # Default libGLU
+  libGLU = libGLDarwinOr mesa_glu;
+
+  # Combined derivation, contains both libGL and libGLU
+  # Please, avoid using this attribute.  It was meant as transitional hack
+  # for packages that assume that libGLU and libGL live in the same prefix.
+  # libGLU_combined propagates both libGL and libGLU
+  libGLU_combined = libGLDarwinOr (buildEnv {
+    name = "libGLU-combined";
+    paths = [ libGL libGLU ];
+    extraOutputsToInstall = [ "dev" ];
+  });
+
+  # Default derivation with libGL.so.1 to link into /run/opengl-drivers (if need)
+  libGL_driver = libGLDarwinOr mesa_drivers;
+
+  libGLSupported = lib.elem system lib.platforms.mesaPlatforms;
+
+  libGLDarwinOr = alternative: if stdenv.isDarwin then libGLDarwin else alternative;
+
+  hurdPartedCross =
+    if targetPlatform != buildPlatform && targetPlatform.config == "i586-pc-gnu"
+    then (makeOverridable
+            ({ hurd }:
+              (parted.override {
+                # Needs the Hurd's libstore.
+                inherit hurd;
+
+                # The Hurd wants a libparted.a.
+                enableStatic = true;
+
+                gettext = null;
+                readline = null;
+                devicemapper = null;
+              }).crossDrv)
+           { hurd = gnu.hurdCrossIntermediate; })
+    else null;
+
+  getent =
+    if hostPlatform.isMusl then musl-getent
+    # This may not be right on other platforms, but preserves existing behavior
+    else /* if hostPlatform.libc == "glibc" then */ glibc.bin;
+
+  getconf =
+    if hostPlatform.isMusl then musl-getconf
+    else lib.getBin stdenv.cc.libc;
+
+  ### BUILD SUPPORT
+
+  autoreconfHook = makeSetupHook
+    { deps = [ autoconf automake gettext libtool ]; }
+    ../build-support/setup-hooks/autoreconf.sh;
+
+  autoreconfHook264 = makeSetupHook
+    { deps = [ autoconf264 automake111x gettext libtool ]; }
+    ../build-support/setup-hooks/autoreconf.sh;
+
+  autoPatchelfHook = makeSetupHook
+    { name = "auto-patchelf-hook"; deps = [ file ]; }
+    ../build-support/setup-hooks/auto-patchelf.sh;
+
+  ensureNewerSourcesHook = { year }: makeSetupHook {}
+    (writeScript "ensure-newer-sources-hook.sh" ''
+      postUnpackHooks+=(_ensureNewerSources)
+      _ensureNewerSources() {
+        '${findutils}/bin/find' "$sourceRoot" \
+          '!' -newermt '${year}-01-01' -exec touch -h -d '${year}-01-02' '{}' '+'
+      }
+    '');
+
+  # Zip file format only allows times after year 1980, which makes e.g. Python wheel building fail with:
+  # ValueError: ZIP does not support timestamps before 1980
+  ensureNewerSourcesForZipFilesHook = ensureNewerSourcesHook { year = "1980"; };
+
+  updateAutotoolsGnuConfigScriptsHook = makeSetupHook
+    { substitutions = { gnu_config = gnu-config;}; }
+    ../build-support/setup-hooks/update-autotools-gnu-config-scripts.sh;
+
+  gogUnpackHook = makeSetupHook {
+    name = "gog-unpack-hook";
+    deps = [ innoextract file-rename ]; }
+    ../build-support/setup-hooks/gog-unpack.sh;
+
+  buildEnv = callPackage ../build-support/buildenv { }; # not actually a package
+
+  buildFHSUserEnv = callPackage ../build-support/build-fhs-userenv { };
+
+  buildMaven = callPackage ../build-support/build-maven.nix {};
+
+  castxml = callPackage ../development/tools/castxml { };
+
+  cmark = callPackage ../development/libraries/cmark { };
+
+  dhallToNix = callPackage ../build-support/dhall-to-nix.nix {
+    inherit dhall-nix;
+  };
+
+  diffPlugins = (callPackage ../build-support/plugins.nix {}).diffPlugins;
+
+  dieHook = makeSetupHook {} ../build-support/setup-hooks/die.sh;
+
+  digitalbitbox = libsForQt5.callPackage ../applications/misc/digitalbitbox { };
+
+  # go 1.9 pin until https://github.com/moby/moby/pull/35739
+  dockerTools = callPackage ../build-support/docker { go = go_1_9; };
+
+  docker_compose = pythonPackages.docker_compose;
+
+  docker-ls = callPackage ../tools/misc/docker-ls { };
+
+  dotfiles = callPackage ../applications/misc/dotfiles { };
+
+  dotnetenv = callPackage ../build-support/dotnetenv {
+    dotnetfx = dotnetfx40;
+  };
+
+  dotnetbuildhelpers = callPackage ../build-support/dotnetbuildhelpers { };
+
+  dotnet-sdk = callPackage ../development/compilers/dotnet/sdk/default.nix { };
+
+  dispad = callPackage ../tools/X11/dispad { };
+
+  dump1090 = callPackage ../applications/misc/dump1090 { };
+
+  ebook2cw = callPackage ../applications/misc/ebook2cw { };
+
+  vsenv = callPackage ../build-support/vsenv {
+    vs = vs90wrapper;
+  };
+
+  fetchbower = callPackage ../build-support/fetchbower {
+    inherit (nodePackages) bower2nix;
+  };
+
+  fetchbzr = callPackage ../build-support/fetchbzr { };
+
+  fetchcvs = callPackage ../build-support/fetchcvs { };
+
+  fetchdarcs = callPackage ../build-support/fetchdarcs { };
+
+  fetchdocker = callPackage ../build-support/fetchdocker { };
+
+  fetchDockerConfig = callPackage ../build-support/fetchdocker/fetchDockerConfig.nix { };
+
+  fetchDockerLayer = callPackage ../build-support/fetchdocker/fetchDockerLayer.nix { };
+
+  fetchfossil = callPackage ../build-support/fetchfossil { };
+
+  fetchgit = callPackage ../build-support/fetchgit {
+    git = gitMinimal;
+  };
+
+  fetchgitPrivate = callPackage ../build-support/fetchgit/private.nix { };
+
+  fetchgitLocal = callPackage ../build-support/fetchgitlocal { };
+
+  fetchmtn = callPackage ../build-support/fetchmtn (config.fetchmtn or {});
+
+  fetchMavenArtifact = callPackage ../build-support/fetchmavenartifact { };
+
+  graph-easy = callPackage ../tools/graphics/graph-easy { };
+
+  packer = callPackage ../development/tools/packer { };
+
+  mht2htm = callPackage ../tools/misc/mht2htm { };
+
+  fetchpatch = callPackage ../build-support/fetchpatch { };
+
+  fetchs3 = callPackage ../build-support/fetchs3 { };
+
+  fetchsvn = callPackage ../build-support/fetchsvn {
+    sshSupport = true;
+  };
+
+  fetchsvnrevision = import ../build-support/fetchsvnrevision runCommand subversion;
+
+  fetchsvnssh = callPackage ../build-support/fetchsvnssh {
+    sshSupport = true;
+  };
+
+  fetchhg = callPackage ../build-support/fetchhg { };
 
   # `fetchurl' downloads a file from the network.
   fetchurl = import ../build-support/fetchurl {
@@ -667,22 +1408,6 @@ with pkgs;
 
   kwakd = callPackage ../servers/kwakd { };
 
-  kwm = callPackage ../os-specific/darwin/kwm { };
-
-  khd = callPackage ../os-specific/darwin/khd {
-    inherit (darwin.apple_sdk.frameworks) Carbon Cocoa;
-  };
-
-  reattach-to-user-namespace = callPackage ../os-specific/darwin/reattach-to-user-namespace {};
-
-  skhd = callPackage ../os-specific/darwin/skhd {
-    inherit (darwin.apple_sdk.frameworks) Carbon;
-  };
-
-  qes = callPackage ../os-specific/darwin/qes {
-    inherit (darwin.apple_sdk.frameworks) Carbon;
-  };
-
   xcodeenv = callPackage ../development/mobile/xcodeenv { };
 
   titaniumenv = callPackage ../development/mobile/titaniumenv {
@@ -1554,8 +2279,6 @@ with pkgs;
     inherit (llvmPackages) openmp;
   };
 
-  bzip2 = callPackage ../tools/compression/bzip2 { };
-
   cabextract = callPackage ../tools/archivers/cabextract { };
 
   cadaver = callPackage ../tools/networking/cadaver { };
@@ -1804,13 +2527,6 @@ with pkgs;
 
   cool-retro-term = libsForQt5.callPackage ../applications/misc/cool-retro-term { };
 
-  coreutils = callPackage ../tools/misc/coreutils {
-    aclSupport = stdenv.isLinux;
-    attrSupport = stdenv.isLinux;
-  };
-
-  coreutils-prefixed = coreutils.override { withPrefix = true; singleBinary = false; };
-
   corkscrew = callPackage ../tools/networking/corkscrew { };
 
   cowpatty = callPackage ../tools/security/cowpatty { };
@@ -1971,8 +2687,6 @@ with pkgs;
 
   diffstat = callPackage ../tools/text/diffstat { };
 
-  diffutils = callPackage ../tools/text/diffutils { };
-
   dir2opus = callPackage ../tools/audio/dir2opus {
     inherit (pythonPackages) mutagen python wrapPython;
   };
@@ -2299,8 +3013,6 @@ with pkgs;
 
   fileschanged = callPackage ../tools/misc/fileschanged { };
 
-  findutils = callPackage ../tools/misc/findutils { };
-
   finger_bsd = callPackage ../tools/networking/bsd-finger { };
 
   iprange = callPackage ../applications/networking/firehol/iprange.nix {};
@@ -2455,13 +3167,6 @@ with pkgs;
 
   gauge = callPackage ../development/tools/gauge { };
 
-  gawk = callPackage ../tools/text/gawk {
-    inherit (darwin) locale;
-  };
-
-  gawkInteractive = appendToName "interactive"
-    (gawk.override { interactive = true; });
-
   gawp = callPackage ../tools/misc/gawp { };
 
   gazeboSimulator = recurseIntoAttrs rec {
@@ -2591,12 +3296,8 @@ with pkgs;
     guile = guile_1_8;
   };
 
-  gnugrep = callPackage ../tools/text/gnugrep { };
-
   gnulib = callPackage ../development/tools/gnulib { };
 
-  gnupatch = callPackage ../tools/text/gnupatch { };
-
   gnupg1orig = callPackage ../tools/security/gnupg/1.nix { };
   gnupg1compat = callPackage ../tools/security/gnupg/1compat.nix { };
   gnupg1 = gnupg1compat;    # use config.packageOverrides if you prefer original gnupg1
@@ -2615,12 +3316,6 @@ with pkgs;
   # must have AquaTerm installed separately
   gnuplot_aquaterm = gnuplot.override { aquaterm = true; };
 
-  gnused = callPackage ../tools/text/gnused { };
-  # This is an easy work-around for [:space:] problems.
-  gnused_422 = callPackage ../tools/text/gnused/422.nix { };
-
-  gnutar = callPackage ../tools/archivers/gnutar { };
-
   gnuvd = callPackage ../tools/misc/gnuvd { };
 
   goaccess = callPackage ../tools/misc/goaccess { };
@@ -2793,8 +3488,6 @@ with pkgs;
 
   gvolicon = callPackage ../tools/audio/gvolicon {};
 
-  gzip = callPackage ../tools/compression/gzip { };
-
   gzrt = callPackage ../tools/compression/gzrt { };
 
   httplab = callPackage ../tools/networking/httplab { };
@@ -3537,8 +4230,6 @@ with pkgs;
 
   limesurvey = callPackage ../servers/limesurvey { };
 
-  linuxquota = callPackage ../tools/misc/linuxquota { };
-
   localtime = callPackage ../tools/system/localtime { };
 
   logcheck = callPackage ../tools/system/logcheck {
@@ -3585,10 +4276,6 @@ with pkgs;
 
   lzip = callPackage ../tools/compression/lzip { };
 
-  lzma = xz;
-
-  xz = callPackage ../tools/compression/xz { };
-
   lz4 = callPackage ../tools/compression/lz4 { };
 
   lzbench = callPackage ../tools/compression/lzbench { };
@@ -3628,11 +4315,6 @@ with pkgs;
 
   makerpm = callPackage ../development/tools/makerpm { };
 
-  # See https://github.com/NixOS/nixpkgs/issues/15849. I'm switching on isLinux because
-  # it looks like gnulib is broken on non-linux, so it seems likely that this would cause
-  # trouble on bsd and/or cygwin as well.
-  man = if stdenv.isLinux then man-db else man-old;
-
   man-old = callPackage ../tools/misc/man { };
 
   man-db = callPackage ../tools/misc/man-db { };
@@ -4244,28 +4926,8 @@ with pkgs;
 
   pngout = callPackage ../tools/graphics/pngout { };
 
-  hurdPartedCross =
-    if targetPlatform != buildPlatform && targetPlatform.config == "i586-pc-gnu"
-    then (makeOverridable
-            ({ hurd }:
-              (parted.override {
-                # Needs the Hurd's libstore.
-                inherit hurd;
-
-                # The Hurd wants a libparted.a.
-                enableStatic = true;
-
-                gettext = null;
-                readline = null;
-                devicemapper = null;
-              }).crossDrv)
-           { hurd = gnu.hurdCrossIntermediate; })
-    else null;
-
   ipsecTools = callPackage ../os-specific/linux/ipsec-tools { flex = flex_2_5_35; };
 
-  patch = gnupatch;
-
   patchage = callPackage ../applications/audio/patchage { };
 
   pcapfix = callPackage ../tools/networking/pcapfix { };
@@ -4560,8 +5222,6 @@ with pkgs;
 
   quilt = callPackage ../development/tools/quilt { };
 
-  quota = if stdenv.isLinux then linuxquota else unixtools.quota;
-
   wiggle = callPackage ../development/tools/wiggle { };
 
   radamsa = callPackage ../tools/security/radamsa { };
@@ -5800,546 +6460,233 @@ with pkgs;
 
   yarn = callPackage ../development/tools/yarn  { };
 
-  yarn2nix = callPackage ../development/tools/yarn2nix { };
-  inherit (yarn2nix) mkYarnPackage;
-
-  yasr = callPackage ../applications/audio/yasr { };
-
-  yank = callPackage ../tools/misc/yank { };
-
-  yaml-merge = callPackage ../tools/text/yaml-merge { };
-
-  yeshup = callPackage ../tools/system/yeshup { };
-
-  # To expose more packages for Yi, override the extraPackages arg.
-  yi = callPackage ../applications/editors/yi/wrapper.nix { };
-
-  yle-dl = callPackage ../tools/misc/yle-dl {};
-
-  you-get = python3Packages.callPackage ../tools/misc/you-get { };
-
-  zbackup = callPackage ../tools/backup/zbackup {};
-
-  zbar = callPackage ../tools/graphics/zbar { };
-
-  zdelta = callPackage ../tools/compression/zdelta { };
-
-  zerotierone = callPackage ../tools/networking/zerotierone { };
-
-  zerofree = callPackage ../tools/filesystems/zerofree { };
-
-  zfstools = callPackage ../tools/filesystems/zfstools { };
-
-  zile = callPackage ../applications/editors/zile { };
-
-  zinnia = callPackage ../tools/inputmethods/zinnia { };
-  tegaki-zinnia-japanese = callPackage ../tools/inputmethods/tegaki-zinnia-japanese { };
-
-  zimreader = callPackage ../tools/text/zimreader { };
-
-  zimwriterfs = callPackage ../tools/text/zimwriterfs { };
-
-  par = callPackage ../tools/text/par { };
-
-  zip = callPackage ../tools/archivers/zip { };
-
-  zkfuse = callPackage ../tools/filesystems/zkfuse { };
-
-  zpaq = callPackage ../tools/archivers/zpaq { };
-  zpaqd = callPackage ../tools/archivers/zpaq/zpaqd.nix { };
-
-  zsh-autoenv = callPackage ../tools/misc/zsh-autoenv { };
-
-  zsh-git-prompt = callPackage ../shells/zsh/zsh-git-prompt { };
-
-  zsh-navigation-tools = callPackage ../tools/misc/zsh-navigation-tools { };
-
-  zsh-syntax-highlighting = callPackage ../shells/zsh/zsh-syntax-highlighting { };
-
-  zsh-autosuggestions = callPackage ../shells/zsh/zsh-autosuggestions { };
-
-  zsh-powerlevel9k = callPackage ../shells/zsh/zsh-powerlevel9k { };
-
-  zsh-command-time = callPackage ../shells/zsh/zsh-command-time { };
-
-  zssh = callPackage ../tools/networking/zssh { };
-
-  zstd = callPackage ../tools/compression/zstd { };
-  zstdmt = callPackage ../tools/compression/zstdmt { };
-
-  zsync = callPackage ../tools/compression/zsync { };
-
-  zxing = callPackage ../tools/graphics/zxing {};
-
-
-  ### SHELLS
-
-  runtimeShell = "${runtimeShellPackage}/bin/bash";
-  runtimeShellPackage = bash;
-
-  bash = lowPrio (callPackage ../shells/bash/4.4.nix {
-    texinfo = null;
-    interactive = stdenv.isCygwin; # patch for cygwin requires readline support
-  });
-
-  # WARNING: this attribute is used by nix-shell so it shouldn't be removed/renamed
-  bashInteractive = appendToName "interactive" (callPackage ../shells/bash/4.4.nix {
-    interactive = true;
-  });
-
-  bash-completion = callPackage ../shells/bash/bash-completion { };
-
-  nix-bash-completions = callPackage ../shells/bash/nix-bash-completions { };
-
-  dash = callPackage ../shells/dash { };
-
-  dashing = callPackage ../tools/misc/dashing { };
-
-  es = callPackage ../shells/es { };
-
-  fish = callPackage ../shells/fish { };
-
-  fish-foreign-env = callPackage ../shells/fish/fish-foreign-env { };
-
-  ion = callPackage ../shells/ion { };
-
-  mksh = callPackage ../shells/mksh { };
-
-  oh = callPackage ../shells/oh { };
-
-  oil = callPackage ../shells/oil { };
-
-  pash = callPackage ../shells/pash { };
-
-  tcsh = callPackage ../shells/tcsh { };
-
-  rssh = callPackage ../shells/rssh { };
-
-  rush = callPackage ../shells/rush { };
-
-  xonsh = callPackage ../shells/xonsh { };
-
-  zsh = callPackage ../shells/zsh { };
-
-  nix-zsh-completions = callPackage ../shells/zsh/nix-zsh-completions { };
-
-  zsh-completions = callPackage ../shells/zsh/zsh-completions { };
-
-  zsh-prezto = callPackage ../shells/zsh/zsh-prezto { };
-
-  grml-zsh-config = callPackage ../shells/zsh/grml-zsh-config { };
-
-
-  ### DEVELOPMENT / COMPILERS
-
-  abcl = callPackage ../development/compilers/abcl {};
-
-  aldor = callPackage ../development/compilers/aldor { };
-
-  aliceml = callPackage ../development/compilers/aliceml { };
+  yarn2nix = callPackage ../development/tools/yarn2nix { };
+  inherit (yarn2nix) mkYarnPackage;
 
-  arachne-pnr = callPackage ../development/compilers/arachne-pnr { };
+  yasr = callPackage ../applications/audio/yasr { };
 
-  asn1c = callPackage ../development/compilers/asn1c { };
+  yank = callPackage ../tools/misc/yank { };
 
-  aspectj = callPackage ../development/compilers/aspectj { };
+  yaml-merge = callPackage ../tools/text/yaml-merge { };
 
-  ats = callPackage ../development/compilers/ats { };
-  ats2 = callPackage ../development/compilers/ats2 { };
+  yeshup = callPackage ../tools/system/yeshup { };
 
-  avra = callPackage ../development/compilers/avra { };
+  # To expose more packages for Yi, override the extraPackages arg.
+  yi = callPackage ../applications/editors/yi/wrapper.nix { };
 
-  avian = callPackage ../development/compilers/avian {
-    inherit (darwin.apple_sdk.frameworks) CoreServices Foundation;
-    stdenv = if stdenv.cc.isGNU then overrideCC stdenv gcc49 else stdenv;
-  };
+  yle-dl = callPackage ../tools/misc/yle-dl {};
 
-  bigloo = callPackage ../development/compilers/bigloo { };
+  you-get = python3Packages.callPackage ../tools/misc/you-get { };
 
-  binaryen = callPackage ../development/compilers/binaryen { };
+  zbackup = callPackage ../tools/backup/zbackup {};
 
-  boo = callPackage ../development/compilers/boo {
-    inherit (gnome2) gtksourceview;
-  };
+  zbar = callPackage ../tools/graphics/zbar { };
 
-  colm = callPackage ../development/compilers/colm { };
+  zdelta = callPackage ../tools/compression/zdelta { };
 
-  fetchegg = callPackage ../build-support/fetchegg { };
+  zerotierone = callPackage ../tools/networking/zerotierone { };
 
-  eggDerivation = callPackage ../development/compilers/chicken/eggDerivation.nix { };
+  zerofree = callPackage ../tools/filesystems/zerofree { };
 
-  chicken = callPackage ../development/compilers/chicken {
-    bootstrap-chicken = chicken.override { bootstrap-chicken = null; };
-  };
+  zfstools = callPackage ../tools/filesystems/zfstools { };
 
-  egg2nix = callPackage ../development/tools/egg2nix {
-    chickenEggs = callPackage ../development/tools/egg2nix/chicken-eggs.nix { };
-  };
+  zile = callPackage ../applications/editors/zile { };
 
-  ccl = callPackage ../development/compilers/ccl {
-    inherit (darwin) bootstrap_cmds;
-  };
+  zinnia = callPackage ../tools/inputmethods/zinnia { };
+  tegaki-zinnia-japanese = callPackage ../tools/inputmethods/tegaki-zinnia-japanese { };
 
-  chez = callPackage ../development/compilers/chez {
-    inherit (darwin) cctools;
-  };
+  zimreader = callPackage ../tools/text/zimreader { };
 
-  clang = llvmPackages.clang;
+  zimwriterfs = callPackage ../tools/text/zimwriterfs { };
 
-  clang-sierraHack = clang.override {
-    name = "clang-wrapper-with-reexport-hack";
-    bintools = darwin.binutils.override {
-      useMacosReexportHack = true;
-      bintools = darwin.binutils.bintools.override {
-        cctools = darwin.cctools.override {
-          enableDumpNormalizedLibArgs = true;
-        };
-      };
-    };
-  };
+  par = callPackage ../tools/text/par { };
 
-  clang_6  = llvmPackages_6.clang;
-  clang_5  = llvmPackages_5.clang;
-  clang_4  = llvmPackages_4.clang;
-  clang_39 = llvmPackages_39.clang;
-  clang_38 = llvmPackages_38.clang;
-  clang_37 = llvmPackages_37.clang;
-  clang_35 = wrapCC llvmPackages_35.clang;
-  clang_34 = wrapCC llvmPackages_34.clang;
+  zip = callPackage ../tools/archivers/zip { };
 
-  clang-tools = callPackage ../development/tools/clang-tools { };
+  zkfuse = callPackage ../tools/filesystems/zkfuse { };
 
-  clang-analyzer = callPackage ../development/tools/analysis/clang-analyzer { };
+  zpaq = callPackage ../tools/archivers/zpaq { };
+  zpaqd = callPackage ../tools/archivers/zpaq/zpaqd.nix { };
 
-  clangSelf = clangWrapSelf llvmPackagesSelf.clang;
+  zsh-autoenv = callPackage ../tools/misc/zsh-autoenv { };
 
-  clangWrapSelf = build: ccWrapperFun {
-    cc = build;
-    isClang = true;
-    inherit stdenvNoCC;
-    inherit (targetPackages.stdenv.cc) bintools libc;
-    extraPackages = [ libcxx libcxxabi ];
-    nativeTools = false;
-    nativeLibc = false;
-  };
+  zsh-git-prompt = callPackage ../shells/zsh/zsh-git-prompt { };
 
-  #Use this instead of stdenv to build with clang
-  clangStdenv = if stdenv.cc.isClang then stdenv else lowPrio llvmPackages.stdenv;
-  clang-sierraHack-stdenv = overrideCC stdenv clang-sierraHack;
-  libcxxStdenv = if stdenv.isDarwin then stdenv else lowPrio llvmPackages.libcxxStdenv;
+  zsh-navigation-tools = callPackage ../tools/misc/zsh-navigation-tools { };
 
-  clasp-common-lisp = callPackage ../development/compilers/clasp {};
+  zsh-syntax-highlighting = callPackage ../shells/zsh/zsh-syntax-highlighting { };
 
-  clean = callPackage ../development/compilers/clean { };
+  zsh-autosuggestions = callPackage ../shells/zsh/zsh-autosuggestions { };
 
-  closurecompiler = callPackage ../development/compilers/closure { };
+  zsh-powerlevel9k = callPackage ../shells/zsh/zsh-powerlevel9k { };
 
-  cmdstan = callPackage ../development/compilers/cmdstan { };
+  zsh-command-time = callPackage ../shells/zsh/zsh-command-time { };
 
-  cmucl_binary = callPackage_i686 ../development/compilers/cmucl/binary.nix { };
+  zssh = callPackage ../tools/networking/zssh { };
 
-  compcert = callPackage ../development/compilers/compcert { };
+  zstd = callPackage ../tools/compression/zstd { };
+  zstdmt = callPackage ../tools/compression/zstdmt { };
 
-  cpp-gsl = callPackage ../development/libraries/cpp-gsl { };
+  zsync = callPackage ../tools/compression/zsync { };
 
-  # Users installing via `nix-env` will likely be using the REPL,
-  # which has a hard dependency on Z3, so make sure it is available.
-  cryptol = haskellPackages.cryptol.overrideDerivation (oldAttrs: {
-    buildInputs = (oldAttrs.buildInputs or []) ++ [ makeWrapper ];
-    installPhase = (oldAttrs.installPhase or "") + ''
-      wrapProgram $out/bin/cryptol \
-        --prefix 'PATH' ':' "${lib.getBin z3}/bin"
-    '';
-  });
+  zxing = callPackage ../tools/graphics/zxing {};
 
-  crystal = callPackage ../development/compilers/crystal { };
 
-  devpi-client = callPackage ../development/tools/devpi-client {};
+  ### SHELLS
 
-  devpi-server = callPackage ../development/tools/devpi-server {};
+  bash-completion = callPackage ../shells/bash/bash-completion { };
 
-  dotty = callPackage ../development/compilers/scala/dotty.nix { jre = jre8;};
+  nix-bash-completions = callPackage ../shells/bash/nix-bash-completions { };
 
-  drumstick = callPackage ../development/libraries/drumstick { };
+  dash = callPackage ../shells/dash { };
 
-  ecl = callPackage ../development/compilers/ecl { };
-  ecl_16_1_2 = callPackage ../development/compilers/ecl/16.1.2.nix { };
+  dashing = callPackage ../tools/misc/dashing { };
 
-  eli = callPackage ../development/compilers/eli { };
+  es = callPackage ../shells/es { };
 
-  eql = callPackage ../development/compilers/eql {};
+  fish = callPackage ../shells/fish { };
 
-  elmPackages = recurseIntoAttrs (callPackage ../development/compilers/elm { });
+  fish-foreign-env = callPackage ../shells/fish/fish-foreign-env { };
 
-  adobe_flex_sdk = callPackage ../development/compilers/adobe-flex-sdk { };
+  ion = callPackage ../shells/ion { };
 
-  fpc = callPackage ../development/compilers/fpc { };
+  mksh = callPackage ../shells/mksh { };
 
-  gambit = callPackage ../development/compilers/gambit { };
-  gambit-unstable = callPackage ../development/compilers/gambit/unstable.nix { };
-  gerbil = callPackage ../development/compilers/gerbil { };
-  gerbil-unstable = callPackage ../development/compilers/gerbil/unstable.nix { };
+  oh = callPackage ../shells/oh { };
 
-  gccFun = callPackage ../development/compilers/gcc/7;
-  gcc = gcc7;
-  gcc-unwrapped = gcc.cc;
+  oil = callPackage ../shells/oil { };
 
-  gccStdenv = if stdenv.cc.isGNU then stdenv else stdenv.override {
-    allowedRequisites = null;
-    cc = gcc;
-    # Remove libcxx/libcxxabi, and add clang for AS if on darwin (it uses
-    # clang's internal assembler).
-    extraBuildInputs = lib.optional hostPlatform.isDarwin clang.cc;
-  };
+  pash = callPackage ../shells/pash { };
 
-  gcc7Stdenv = overrideCC gccStdenv gcc7;
-  gcc8Stdenv = overrideCC gccStdenv gcc8;
+  tcsh = callPackage ../shells/tcsh { };
 
-  wrapCCMulti = cc:
-    if system == "x86_64-linux" then let
-      # Binutils with glibc multi
-      bintools = cc.bintools.override {
-        libc = glibc_multi;
-      };
-    in lowPrio (wrapCCWith {
-      cc = cc.cc.override {
-        stdenv = overrideCC stdenv (wrapCCWith {
-          cc = cc.cc;
-          inherit bintools;
-          libc = glibc_multi;
-        });
-        profiledCompiler = false;
-        enableMultilib = true;
-      };
-      libc = glibc_multi;
-      inherit bintools;
-      extraBuildCommands = ''
-        echo "dontMoveLib64=1" >> $out/nix-support/setup-hook
-      '';
-  }) else throw "Multilib ${cc.name} not supported on ‘${system}’";
+  rssh = callPackage ../shells/rssh { };
 
-  wrapClangMulti = clang:
-    if system == "x86_64-linux" then
-      callPackage ../development/compilers/llvm/multi.nix {
-        inherit clang;
-        gcc32 = pkgsi686Linux.gcc;
-        gcc64 = pkgs.gcc;
-      }
-    else throw "Multilib ${clang.cc.name} not supported on '${system}'";
+  rush = callPackage ../shells/rush { };
 
-  gcc_multi = wrapCCMulti gcc;
-  clang_multi = wrapClangMulti clang;
+  xonsh = callPackage ../shells/xonsh { };
 
-  gccMultiStdenv = overrideCC stdenv gcc_multi;
-  clangMultiStdenv = overrideCC stdenv clang_multi;
-  multiStdenv = if stdenv.cc.isClang then clangMultiStdenv else gccMultiStdenv;
+  zsh = callPackage ../shells/zsh { };
 
-  gcc_debug = lowPrio (wrapCC (gcc.cc.override {
-    stripped = false;
-  }));
+  nix-zsh-completions = callPackage ../shells/zsh/nix-zsh-completions { };
 
-  gccApple = throw "gccApple is no longer supported";
+  zsh-completions = callPackage ../shells/zsh/zsh-completions { };
 
-  libstdcxxHook = makeSetupHook
-    { substitutions = { gcc = gcc-unwrapped; }; }
-    ../development/compilers/gcc/libstdc++-hook.sh;
+  zsh-prezto = callPackage ../shells/zsh/zsh-prezto { };
 
-  # Can't just overrideCC, because then the stdenv-cross mkDerivation will be
-  # thrown away. TODO: find a better solution for this.
-  crossLibcStdenv = buildPackages.makeStdenvCross {
-    inherit (buildPackages.buildPackages) stdenv;
-    inherit buildPlatform hostPlatform targetPlatform;
-    cc = buildPackages.gccCrossStageStatic;
-  };
+  grml-zsh-config = callPackage ../shells/zsh/grml-zsh-config { };
 
-  # The GCC used to build libc for the target platform. Normal gccs will be
-  # built with, and use, that cross-compiled libc.
-  gccCrossStageStatic = assert targetPlatform != buildPlatform; let
-    libcCross1 =
-      if targetPlatform.libc == "msvcrt" then targetPackages.windows.mingw_w64_headers
-      else if targetPlatform.libc == "libSystem" then darwin.xcode
-      else if targetPlatform.libc == "musl" then musl
-      else null;
-    binutils1 = wrapBintoolsWith {
-      bintools = binutils-unwrapped;
-      libc = libcCross1;
-    };
-    in wrapCCWith {
-      name = "gcc-cross-wrapper";
-      cc = gccFun {
-        # copy-pasted
-        inherit noSysDirs;
-        # PGO seems to speed up compilation by gcc by ~10%, see #445 discussion
-        profiledCompiler = with stdenv; (!isDarwin && (isi686 || isx86_64));
-        isl = if !stdenv.isDarwin then isl_0_17 else null;
 
-        # just for stage static
-        crossStageStatic = true;
-        langCC = false;
-        libcCross = libcCross1;
-        targetPackages.stdenv.cc.bintools = binutils1;
-        enableShared = false;
-      };
-      bintools = binutils1;
-      libc = libcCross1;
-  };
+  ### DEVELOPMENT / COMPILERS
 
-  # Only needed for mingw builds
-  gccCrossMingw2 = assert targetPlatform != buildPlatform; wrapCCWith {
-    name = "gcc-cross-wrapper";
-    cc = gccCrossStageStatic.gcc;
-    libc = windows.mingw_headers2;
-    inherit binutils;
-  };
+  abcl = callPackage ../development/compilers/abcl {};
 
-  gcc48 = lowPrio (wrapCC (callPackage ../development/compilers/gcc/4.8 {
-    inherit noSysDirs;
+  aldor = callPackage ../development/compilers/aldor { };
 
-    # PGO seems to speed up compilation by gcc by ~10%, see #445 discussion
-    profiledCompiler = with stdenv; (!isSunOS && !isDarwin && (isi686 || isx86_64));
+  aliceml = callPackage ../development/compilers/aliceml { };
 
-    libcCross = if targetPlatform != buildPlatform then libcCross else null;
+  arachne-pnr = callPackage ../development/compilers/arachne-pnr { };
 
-    isl = if !stdenv.isDarwin then isl_0_14 else null;
-    cloog = if !stdenv.isDarwin then cloog else null;
-    texinfo = texinfo5; # doesn't validate since 6.1 -> 6.3 bump
-  }));
+  asn1c = callPackage ../development/compilers/asn1c { };
 
-  gcc49 = lowPrio (wrapCC (callPackage ../development/compilers/gcc/4.9 {
-    inherit noSysDirs;
+  aspectj = callPackage ../development/compilers/aspectj { };
 
-    # PGO seems to speed up compilation by gcc by ~10%, see #445 discussion
-    profiledCompiler = with stdenv; (!isDarwin && (isi686 || isx86_64));
+  ats = callPackage ../development/compilers/ats { };
+  ats2 = callPackage ../development/compilers/ats2 { };
 
-    libcCross = if targetPlatform != buildPlatform then libcCross else null;
+  avra = callPackage ../development/compilers/avra { };
 
-    isl = if !stdenv.isDarwin then isl_0_11 else null;
+  avian = callPackage ../development/compilers/avian {
+    inherit (darwin.apple_sdk.frameworks) CoreServices Foundation;
+    stdenv = if stdenv.cc.isGNU then overrideCC stdenv gcc49 else stdenv;
+  };
 
-    cloog = if !stdenv.isDarwin then cloog_0_18_0 else null;
-  }));
+  bigloo = callPackage ../development/compilers/bigloo { };
 
-  gcc5 = lowPrio (wrapCC (callPackage ../development/compilers/gcc/5 {
-    inherit noSysDirs;
+  binaryen = callPackage ../development/compilers/binaryen { };
 
-    # PGO seems to speed up compilation by gcc by ~10%, see #445 discussion
-    profiledCompiler = with stdenv; (!isDarwin && (isi686 || isx86_64));
+  boo = callPackage ../development/compilers/boo {
+    inherit (gnome2) gtksourceview;
+  };
 
-    libcCross = if targetPlatform != buildPlatform then libcCross else null;
+  colm = callPackage ../development/compilers/colm { };
 
-    isl = if !stdenv.isDarwin then isl_0_14 else null;
-  }));
+  fetchegg = callPackage ../build-support/fetchegg { };
 
-  gcc6 = lowPrio (wrapCC (callPackage ../development/compilers/gcc/6 {
-    inherit noSysDirs;
+  eggDerivation = callPackage ../development/compilers/chicken/eggDerivation.nix { };
 
-    # PGO seems to speed up compilation by gcc by ~10%, see #445 discussion
-    profiledCompiler = with stdenv; (!isDarwin && (isi686 || isx86_64));
+  chicken = callPackage ../development/compilers/chicken {
+    bootstrap-chicken = chicken.override { bootstrap-chicken = null; };
+  };
 
-    libcCross = if targetPlatform != buildPlatform then libcCross else null;
+  egg2nix = callPackage ../development/tools/egg2nix {
+    chickenEggs = callPackage ../development/tools/egg2nix/chicken-eggs.nix { };
+  };
 
-    isl = if !stdenv.isDarwin then isl_0_14 else null;
-  }));
+  ccl = callPackage ../development/compilers/ccl {
+    inherit (darwin) bootstrap_cmds;
+  };
 
-  gcc7 = lowPrio (wrapCC (callPackage ../development/compilers/gcc/7 {
-    inherit noSysDirs;
+  chez = callPackage ../development/compilers/chez {
+    inherit (darwin) cctools;
+  };
 
-    # PGO seems to speed up compilation by gcc by ~10%, see #445 discussion
-    profiledCompiler = with stdenv; (!isDarwin && (isi686 || isx86_64));
+  clasp-common-lisp = callPackage ../development/compilers/clasp {};
 
-    libcCross = if targetPlatform != buildPlatform then libcCross else null;
+  clean = callPackage ../development/compilers/clean { };
 
-    isl = if !stdenv.isDarwin then isl_0_17 else null;
-  }));
+  closurecompiler = callPackage ../development/compilers/closure { };
 
-  gcc8 = lowPrio (wrapCC (callPackage ../development/compilers/gcc/8 {
-    inherit noSysDirs;
+  cmdstan = callPackage ../development/compilers/cmdstan { };
 
-    # PGO seems to speed up compilation by gcc by ~10%, see #445 discussion
-    profiledCompiler = with stdenv; (!isDarwin && (isi686 || isx86_64));
+  cmucl_binary = callPackage_i686 ../development/compilers/cmucl/binary.nix { };
 
-    libcCross = if targetPlatform != buildPlatform then libcCross else null;
+  compcert = callPackage ../development/compilers/compcert { };
 
-    isl = if !stdenv.isDarwin then isl_0_17 else null;
-  }));
+  cpp-gsl = callPackage ../development/libraries/cpp-gsl { };
 
-  gcc-snapshot = lowPrio (wrapCC (callPackage ../development/compilers/gcc/snapshot {
-    inherit noSysDirs;
+  # Users installing via `nix-env` will likely be using the REPL,
+  # which has a hard dependency on Z3, so make sure it is available.
+  cryptol = haskellPackages.cryptol.overrideDerivation (oldAttrs: {
+    buildInputs = (oldAttrs.buildInputs or []) ++ [ makeWrapper ];
+    installPhase = (oldAttrs.installPhase or "") + ''
+      wrapProgram $out/bin/cryptol \
+        --prefix 'PATH' ':' "${lib.getBin z3}/bin"
+    '';
+  });
 
-    # PGO seems to speed up compilation by gcc by ~10%, see #445 discussion
-    profiledCompiler = with stdenv; (!isDarwin && (isi686 || isx86_64));
+  crystal = callPackage ../development/compilers/crystal { };
 
-    libcCross = if targetPlatform != buildPlatform then libcCross else null;
+  devpi-client = callPackage ../development/tools/devpi-client {};
 
-    isl = isl_0_17;
-  }));
+  devpi-server = callPackage ../development/tools/devpi-server {};
 
-  gfortran = gfortran7;
+  dotty = callPackage ../development/compilers/scala/dotty.nix { jre = jre8;};
 
-  gfortran48 = wrapCC (gcc48.cc.override {
-    name = "gfortran";
-    langFortran = true;
-    langCC = false;
-    langC = false;
-    profiledCompiler = false;
-  });
+  drumstick = callPackage ../development/libraries/drumstick { };
 
-  gfortran49 = wrapCC (gcc49.cc.override {
-    name = "gfortran";
-    langFortran = true;
-    langCC = false;
-    langC = false;
-    profiledCompiler = false;
-  });
+  ecl = callPackage ../development/compilers/ecl { };
+  ecl_16_1_2 = callPackage ../development/compilers/ecl/16.1.2.nix { };
 
-  gfortran5 = wrapCC (gcc5.cc.override {
-    name = "gfortran";
-    langFortran = true;
-    langCC = false;
-    langC = false;
-    profiledCompiler = false;
-  });
+  eli = callPackage ../development/compilers/eli { };
 
-  gfortran6 = wrapCC (gcc6.cc.override {
-    name = "gfortran";
-    langFortran = true;
-    langCC = false;
-    langC = false;
-    profiledCompiler = false;
-  });
+  eql = callPackage ../development/compilers/eql {};
 
-  gfortran7 = wrapCC (gcc7.cc.override {
-    name = "gfortran";
-    langFortran = true;
-    langCC = false;
-    langC = false;
-    profiledCompiler = false;
-  });
+  elmPackages = recurseIntoAttrs (callPackage ../development/compilers/elm { });
 
-  gcj = gcj6;
-  gcj6 = wrapCC (gcc6.cc.override {
-    name = "gcj";
-    langJava = true;
-    langFortran = false;
-    langCC = false;
-    langC = false;
-    profiledCompiler = false;
-    inherit zip unzip zlib boehmgc gettext pkgconfig perl;
-    inherit (gnome2) libart_lgpl;
-  });
+  adobe_flex_sdk = callPackage ../development/compilers/adobe-flex-sdk { };
+
+  fpc = callPackage ../development/compilers/fpc { };
+
+  gambit = callPackage ../development/compilers/gambit { };
+  gambit-unstable = callPackage ../development/compilers/gambit/unstable.nix { };
+  gerbil = callPackage ../development/compilers/gerbil { };
+  gerbil-unstable = callPackage ../development/compilers/gerbil/unstable.nix { };
 
   gnu-smalltalk = callPackage ../development/compilers/gnu-smalltalk {
     emacsSupport = config.emacsSupport or false;
   };
 
-  gccgo = gccgo6;
-  gccgo6 = wrapCC (gcc6.cc.override {
-    name = "gccgo6";
-    langCC = true; #required for go.
-    langC = true;
-    langGo = true;
-    profiledCompiler = false;
-  });
-
   gcl = callPackage ../development/compilers/gcl {
     gmp = gmp4;
   };
@@ -6630,93 +6977,11 @@ with pkgs;
     fpc = fpc;
   };
 
-  lessc = callPackage ../development/compilers/lessc { };
-
-  liquibase = callPackage ../development/tools/database/liquibase { };
-
-  lizardfs = callPackage ../tools/filesystems/lizardfs { };
-
-  lld = llvmPackages.lld;
-  lld_4 = llvmPackages_4.lld;
-  lld_5 = llvmPackages_5.lld;
-  lld_6 = llvmPackages_6.lld;
-
-  lldb = llvmPackages.lldb;
-  lldb_4 = llvmPackages_4.lldb;
-  lldb_5 = llvmPackages_5.lldb;
-  lldb_6 = llvmPackages_6.lldb;
-
-  llvm = llvmPackages.llvm;
-
-  llvm_6  = llvmPackages_6.llvm;
-  llvm_5  = llvmPackages_5.llvm;
-  llvm_4  = llvmPackages_4.llvm;
-  llvm_39 = llvmPackages_39.llvm;
-  llvm_38 = llvmPackages_38.llvm;
-  llvm_37 = llvmPackages_37.llvm;
-  llvm_35 = llvmPackages_35.llvm;
-  llvm_34 = llvmPackages_34.llvm;
-
-  llvmPackages = recurseIntoAttrs llvmPackages_5;
-
-  llvmPackagesSelf = llvmPackages_34.override {
-    stdenv = libcxxStdenv;
-  };
-
-  llvmPackages_34 = callPackage ../development/compilers/llvm/3.4 ({
-    isl = isl_0_12;
-  } // stdenv.lib.optionalAttrs (stdenv.cc.isGNU && stdenv.hostPlatform.isi686) {
-    stdenv = overrideCC stdenv gcc6;
-  });
-
-  llvmPackages_35 = callPackage ../development/compilers/llvm/3.5 ({
-    isl = isl_0_14;
-  } // stdenv.lib.optionalAttrs (stdenv.cc.isGNU && stdenv.hostPlatform.isi686) {
-    stdenv = overrideCC stdenv gcc6;
-  });
-
-  llvmPackages_37 = callPackage ../development/compilers/llvm/3.7 ({
-    inherit (stdenvAdapters) overrideCC;
-  } // stdenv.lib.optionalAttrs (stdenv.cc.isGNU && stdenv.hostPlatform.isi686) {
-    stdenv = overrideCC stdenv gcc6;
-  });
-
-  llvmPackages_38 = callPackage ../development/compilers/llvm/3.8 ({
-    inherit (stdenvAdapters) overrideCC;
-  } // stdenv.lib.optionalAttrs (stdenv.cc.isGNU && stdenv.hostPlatform.isi686) {
-    stdenv = overrideCC stdenv gcc6;
-  });
-
-  llvmPackages_39 = callPackage ../development/compilers/llvm/3.9 ({
-    inherit (stdenvAdapters) overrideCC;
-  } // stdenv.lib.optionalAttrs (stdenv.cc.isGNU && stdenv.hostPlatform.isi686) {
-    stdenv = overrideCC stdenv gcc6;
-  });
-
-  llvmPackages_4 = callPackage ../development/compilers/llvm/4 ({
-    inherit (stdenvAdapters) overrideCC;
-  } // stdenv.lib.optionalAttrs (stdenv.cc.isGNU && stdenv.hostPlatform.isi686) {
-    stdenv = overrideCC stdenv gcc6;
-  });
-
-  llvmPackages_5 = callPackage ../development/compilers/llvm/5 ({
-    inherit (stdenvAdapters) overrideCC;
-  } // stdenv.lib.optionalAttrs stdenv.isDarwin {
-    cmake = cmake.override {
-      isBootstrap = true;
-      majorVersion = "3.9"; # 3.10.2: 'ApplicationServices/ApplicationServices.h' file not found
-    };
-    libxml2 = libxml2.override { pythonSupport = false; };
-    python2 = callPackage ../development/interpreters/python/cpython/2.7/boot.nix { inherit (darwin) CF configd; };
-  } // stdenv.lib.optionalAttrs (stdenv.cc.isGNU && stdenv.hostPlatform.isi686) {
-    stdenv = overrideCC stdenv gcc6; # with gcc-7: undefined reference to `__divmoddi4'
-  });
+  lessc = callPackage ../development/compilers/lessc { };
 
-  llvmPackages_6 = callPackage ../development/compilers/llvm/6 ({
-    inherit (stdenvAdapters) overrideCC;
-  } // stdenv.lib.optionalAttrs (stdenv.cc.isGNU && stdenv.hostPlatform.isi686) {
-    stdenv = overrideCC stdenv gcc6; # with gcc-7: undefined reference to `__divmoddi4'
-  });
+  liquibase = callPackage ../development/tools/database/liquibase { };
+
+  lizardfs = callPackage ../tools/filesystems/lizardfs { };
 
   manticore = callPackage ../development/compilers/manticore { };
 
@@ -6963,43 +7228,6 @@ with pkgs;
 
   wla-dx = callPackage ../development/compilers/wla-dx { };
 
-  wrapCCWith = { name ? "", cc, bintools, libc, extraBuildCommands ? "" }:
-      ccWrapperFun rec {
-    nativeTools = targetPlatform == hostPlatform && stdenv.cc.nativeTools or false;
-    nativeLibc = targetPlatform == hostPlatform && stdenv.cc.nativeLibc or false;
-    nativePrefix = stdenv.cc.nativePrefix or "";
-    noLibc = !nativeLibc && (libc == null);
-
-    isGNU = cc.isGNU or false;
-    isClang = cc.isClang or false;
-
-    inherit name cc bintools libc extraBuildCommands;
-  };
-
-  ccWrapperFun = callPackage ../build-support/cc-wrapper;
-  bintoolsWrapperFun = callPackage ../build-support/bintools-wrapper;
-
-  wrapCC = cc: wrapCCWith {
-    name = lib.optionalString (targetPlatform != hostPlatform) "gcc-cross-wrapper";
-    inherit cc;
-    # This should be the only bintools runtime dep with this sort of logic. The
-    # Others should instead delegate to the next stage's choice with
-    # `targetPackages.stdenv.cc.bintools`. This one is different just to
-    # provide the default choice, avoiding infinite recursion.
-    bintools = if targetPlatform.isDarwin then darwin.binutils else binutils;
-    libc = if targetPlatform != hostPlatform then libcCross else stdenv.cc.libc;
-  };
-
-  wrapBintoolsWith = { bintools, libc, extraBuildCommands ? "" }: bintoolsWrapperFun {
-    nativeTools = targetPlatform == hostPlatform && stdenv.cc.nativeTools or false;
-    nativeLibc = targetPlatform == hostPlatform && stdenv.cc.nativeLibc or false;
-    nativePrefix = stdenv.cc.nativePrefix or "";
-
-    noLibc = (libc == null);
-
-    inherit bintools libc extraBuildCommands;
-  };
-
   # prolog
   yap = callPackage ../development/compilers/yap { };
 
@@ -7597,21 +7825,6 @@ with pkgs;
 
   bin_replace_string = callPackage ../development/tools/misc/bin_replace_string { };
 
-  binutils-unwrapped = callPackage ../development/tools/misc/binutils {
-    # FHS sys dirs presumably only have stuff for the build platform
-    noSysDirs = (targetPlatform != buildPlatform) || noSysDirs;
-  };
-  binutils = wrapBintoolsWith {
-    libc = if targetPlatform != hostPlatform then libcCross else stdenv.cc.libc;
-    bintools = binutils-unwrapped;
-  };
-  binutils_nogold = lowPrio (wrapBintoolsWith {
-    libc = if targetPlatform != hostPlatform then libcCross else stdenv.cc.libc;
-    bintools = binutils-unwrapped.override {
-      gold = false;
-    };
-  });
-
   bison2 = callPackage ../development/tools/parsing/bison/2.x.nix { };
   bison3 = callPackage ../development/tools/parsing/bison/3.x.nix { };
   bison = bison3;
@@ -7769,9 +7982,6 @@ with pkgs;
 
   csslint = callPackage ../development/web/csslint { };
 
-  libcxx = llvmPackages.libcxx;
-  libcxxabi = llvmPackages.libcxxabi;
-
   librarian-puppet-go = callPackage ../development/tools/librarian-puppet-go { };
 
   libstdcxx5 = callPackage ../development/libraries/libstdc++5 { };
@@ -7923,11 +8133,6 @@ with pkgs;
 
   gnum4 = callPackage ../development/tools/misc/gnum4 { };
 
-  gnumake382 = callPackage ../development/tools/build-managers/gnumake/3.82 { };
-  gnumake3 = gnumake382;
-  gnumake42 = callPackage ../development/tools/build-managers/gnumake/4.2 { };
-  gnumake = gnumake42;
-
   gnustep = recurseIntoAttrs (callPackage ../desktops/gnustep {});
 
   gob2 = callPackage ../development/tools/misc/gob2 { };
@@ -9065,49 +9270,6 @@ with pkgs;
   glfw2 = callPackage ../development/libraries/glfw/2.x.nix { };
   glfw3 = callPackage ../development/libraries/glfw/3.x.nix { };
 
-  glibc = callPackage ../development/libraries/glibc {
-    installLocales = config.glibc.locales or false;
-  };
-
-  glibc_memusage = callPackage ../development/libraries/glibc {
-    installLocales = false;
-    withGd = true;
-  };
-
-  # Being redundant to avoid cycles on boot. TODO: find a better way
-  glibcCross = callPackage ../development/libraries/glibc {
-    installLocales = config.glibc.locales or false;
-    stdenv = crossLibcStdenv;
-  };
-
-  muslCross = callPackage ../os-specific/linux/musl {
-    stdenv = crossLibcStdenv;
-  };
-
-  # We can choose:
-  libcCrossChooser = name:
-    # libc is hackily often used from the previous stage. This `or`
-    # hack fixes the hack, *sigh*.
-    /**/ if name == "glibc" then targetPackages.glibcCross or glibcCross
-    else if name == "bionic" then targetPackages.bionic
-    else if name == "uclibc" then uclibcCross
-    else if name == "musl" then targetPackages.muslCross or muslCross
-    else if name == "msvcrt" then targetPackages.windows.mingw_w64 or windows.mingw_w64
-    else if targetPlatform.useiOSPrebuilt then targetPackages.iosSdkPkgs.libraries
-    else if name == "libSystem" then darwin.xcode
-    else throw "Unknown libc";
-
-  libcCross = assert targetPlatform != buildPlatform; libcCrossChooser targetPlatform.libc;
-
-  # Only supported on Linux, using glibc
-  glibcLocales = if hostPlatform.libc == "glibc" then callPackage ../development/libraries/glibc/locales.nix { } else null;
-
-  glibcInfo = callPackage ../development/libraries/glibc/info.nix { };
-
-  glibc_multi = callPackage ../development/libraries/glibc/multi.nix {
-    glibc32 = pkgsi686Linux.glibc;
-  };
-
   glm = callPackage ../development/libraries/glm { };
 
   globalplatform = callPackage ../development/libraries/globalplatform { };
@@ -9233,9 +9395,7 @@ with pkgs;
 
   gnu-config = callPackage ../development/libraries/gnu-config { };
 
-  gnu-efi = if hostPlatform.isEfi
-              then callPackage ../development/libraries/gnu-efi { }
-            else null;
+  gnu-efi = callPackage ../development/libraries/gnu-efi { };
 
   gnutls = callPackage
     (if stdenv.isDarwin
@@ -9857,10 +10017,6 @@ with pkgs;
 
   libedit = callPackage ../development/libraries/libedit { };
 
-  libelf = if stdenv.isFreeBSD
-  then callPackage ../development/libraries/libelf-freebsd { }
-  else callPackage ../development/libraries/libelf { };
-
   libetpan = callPackage ../development/libraries/libetpan { };
 
   libexecinfo = callPackage ../development/libraries/libexecinfo { };
@@ -10114,36 +10270,10 @@ with pkgs;
 
   libgsf = callPackage ../development/libraries/libgsf { };
 
-  # GNU libc provides libiconv so systems with glibc don't need to build
-  # libiconv separately. Additionally, Apple forked/repackaged libiconv so we
-  # use that instead of the vanilla version on that OS.
-  #
-  # We also provide `libiconvReal`, which will always be a standalone libiconv,
-  # just in case you want it regardless of platform.
-  libiconv =
-    if (hostPlatform.libc == "glibc" || hostPlatform.libc == "musl")
-      then glibcIconv (if hostPlatform != buildPlatform
-                       then libcCross
-                       else stdenv.cc.libc)
-    else if hostPlatform.isDarwin
-      then darwin.libiconv
-    else libiconvReal;
-
-  glibcIconv = libc: let
-    inherit (builtins.parseDrvName libc.name) name version;
-    libcDev = lib.getDev libc;
-  in runCommand "${name}-iconv-${version}" {} ''
-    mkdir -p $out/include
-    ln -sv ${libcDev}/include/iconv.h $out/include
-  '';
-
-  libiconvReal = callPackage ../development/libraries/libiconv {
+  glibiconv = callPackage ../development/libraries/libiconv {
     fetchurl = fetchurlBoot;
   };
 
-  # On non-GNU systems we need GNU Gettext for libintl.
-  libintl = if hostPlatform.libc != "glibc" then gettext else null;
-
   libid3tag = callPackage ../development/libraries/libid3tag {
     gperf = gperf_3_0;
   };
@@ -10640,37 +10770,12 @@ with pkgs;
 
   mergerfs = callPackage ../tools/filesystems/mergerfs { };
 
-  ## libGL/libGLU/Mesa stuff
-
-  # Default libGL implementation, should provide headers and libGL.so/libEGL.so/... to link agains them
-  libGL = libGLDarwinOr mesa_noglu.stubs;
-
-  # Default libGLU
-  libGLU = libGLDarwinOr mesa_glu;
-
-  # Combined derivation, contains both libGL and libGLU
-  # Please, avoid using this attribute.  It was meant as transitional hack
-  # for packages that assume that libGLU and libGL live in the same prefix.
-  # libGLU_combined propagates both libGL and libGLU
-  libGLU_combined = libGLDarwinOr (buildEnv {
-    name = "libGLU-combined";
-    paths = [ libGL libGLU ];
-    extraOutputsToInstall = [ "dev" ];
-  });
-
-  # Default derivation with libGL.so.1 to link into /run/opengl-drivers (if need)
-  libGL_driver = libGLDarwinOr mesa_drivers;
-
-  libGLSupported = lib.elem system lib.platforms.mesaPlatforms;
-
   libGLDarwin = callPackage ../development/libraries/mesa-darwin {
     inherit (darwin.apple_sdk.frameworks) OpenGL;
     inherit (darwin.apple_sdk.libs) Xplugin;
     inherit (darwin) apple_sdk;
   };
 
-  libGLDarwinOr = alternative: if stdenv.isDarwin then libGLDarwin else alternative;
-
   mesa_noglu = callPackage ../development/libraries/mesa {
     # makes it slower, but during runtime we link against just mesa_drivers
     # through /run/opengl-driver*, which is overriden according to config.grsecurity
@@ -11097,7 +11202,6 @@ with pkgs;
   flatbuffers = callPackage ../development/libraries/flatbuffers { };
 
   gnupth = callPackage ../development/libraries/pth { };
-  pth = if stdenv.hostPlatform.isMusl then npth else gnupth;
 
   ptlib = callPackage ../development/libraries/ptlib {};
 
@@ -13139,13 +13243,6 @@ with pkgs;
 
   crda = callPackage ../os-specific/linux/crda { };
 
-  # Darwin package set
-  #
-  # Even though this is a set of packages not single package, use `callPackage`
-  # not `callPackages` so the per-package callPackages don't have their
-  # `.override` clobbered. C.F. `llvmPackages` which does the same.
-  darwin = callPackage ./darwin-packages.nix { };
-
   devicemapper = lvm2;
 
   disk_indicator = callPackage ../os-specific/linux/disk-indicator { };
@@ -13180,25 +13277,6 @@ with pkgs;
 
   libossp_uuid = callPackage ../development/libraries/libossp-uuid { };
 
-  libuuid =
-    if targetPlatform != buildPlatform && targetPlatform.config == "i586-pc-gnu"
-    then (utillinuxMinimal // {
-      crossDrv = lib.overrideDerivation utillinuxMinimal.crossDrv (args: {
-        # `libblkid' fails to build on GNU/Hurd.
-        configureFlags = args.configureFlags
-          + " --disable-libblkid --disable-mount --disable-libmount"
-          + " --disable-fsck --enable-static --disable-partx";
-        doCheck = false;
-        CPPFLAGS =                    # ugly hack for ugly software!
-          lib.concatStringsSep " "
-            (map (v: "-D${v}=4096")
-                 [ "PATH_MAX" "MAXPATHLEN" "MAXHOSTNAMELEN" ]);
-      });
-    })
-    else if stdenv.isLinux
-    then utillinuxMinimal
-    else null;
-
   light = callPackage ../os-specific/linux/light { };
 
   lightum = callPackage ../os-specific/linux/lightum { };
@@ -13267,11 +13345,6 @@ with pkgs;
 
   nmon = callPackage ../os-specific/linux/nmon { };
 
-  # GNU/Hurd core packages.
-  gnu = recurseIntoAttrs (callPackage ../os-specific/gnu {
-    inherit platform;
-  });
-
   hwdata = callPackage ../os-specific/linux/hwdata { };
 
   i7z = callPackage ../os-specific/linux/i7z { };
@@ -13664,7 +13737,6 @@ with pkgs;
 
   # The current default kernel / kernel modules.
   linuxPackages = linuxPackages_4_14;
-  linux = linuxPackages.kernel;
 
   # Update this when adding the newest kernel major version!
   linuxPackages_latest = linuxPackages_4_16;
@@ -13706,7 +13778,7 @@ with pkgs;
   linuxPackages_testing_bcachefs = recurseIntoAttrs (linuxPackagesFor pkgs.linux_testing_bcachefs);
 
   # Build a kernel for Xen dom0
-  linuxPackages_xen_dom0 = recurseIntoAttrs (linuxPackagesFor (pkgs.linux.override { features.xen_dom0=true; }));
+  linuxPackages_xen_dom0 = recurseIntoAttrs (linuxPackagesFor (pkgs.linuxPackages.kernel.override { features.xen_dom0=true; }));
 
   linuxPackages_latest_xen_dom0 = recurseIntoAttrs (linuxPackagesFor (pkgs.linux_latest.override { features.xen_dom0=true; }));
 
@@ -13718,13 +13790,13 @@ with pkgs;
     };
   });
 
-  linuxPackages_hardened = recurseIntoAttrs (hardenedLinuxPackagesFor pkgs.linux);
+  linuxPackages_hardened = recurseIntoAttrs (hardenedLinuxPackagesFor pkgs.linuxPackages.kernel);
   linux_hardened = linuxPackages_hardened.kernel;
 
   linuxPackages_latest_hardened = recurseIntoAttrs (hardenedLinuxPackagesFor pkgs.linux_latest);
   linux_latest_hardened = linuxPackages_latest_hardened.kernel;
 
-  linuxPackages_xen_dom0_hardened = recurseIntoAttrs (hardenedLinuxPackagesFor (pkgs.linux.override { features.xen_dom0=true; }));
+  linuxPackages_xen_dom0_hardened = recurseIntoAttrs (hardenedLinuxPackagesFor (pkgs.linuxPackages.kernel.override { features.xen_dom0=true; }));
 
   linuxPackages_latest_xen_dom0_hardened = recurseIntoAttrs (hardenedLinuxPackagesFor (pkgs.linux_latest.override { features.xen_dom0=true; }));
 
@@ -13822,22 +13894,6 @@ with pkgs;
 
   multipath-tools = callPackage ../os-specific/linux/multipath-tools { };
 
-  musl = callPackage ../os-specific/linux/musl { };
-  musl-fts = callPackage ../os-specific/linux/musl/fts.nix { };
-  musl-getconf = callPackage ../os-specific/linux/musl/getconf.nix { };
-  musl-getent = callPackage ../os-specific/linux/musl/getent.nix { };
-  getent =
-    if hostPlatform.isMusl then musl-getent
-    # This may not be right on other platforms, but preserves existing behavior
-    else /* if hostPlatform.libc == "glibc" then */ glibc.bin;
-
-  getconf =
-    if hostPlatform.isMusl then musl-getconf
-    else lib.getBin stdenv.cc.libc;
-
-  nettools = if stdenv.isLinux then callPackage ../os-specific/linux/net-tools { }
-             else unixtools.nettools;
-
   nftables = callPackage ../os-specific/linux/nftables { };
 
   numactl = callPackage ../os-specific/linux/numactl { };
@@ -13896,8 +13952,6 @@ with pkgs;
 
   gogoclient = callPackage ../os-specific/linux/gogoclient { };
 
-  linux-pam = callPackage ../os-specific/linux/pam { };
-
   nss_ldap = callPackage ../os-specific/linux/nss_ldap { };
 
   odroid-xu3-bootloader = callPackage ../tools/misc/odroid-xu3-bootloader { };
@@ -13908,8 +13962,6 @@ with pkgs;
 
   pagemon = callPackage ../os-specific/linux/pagemon { };
 
-  pam = if stdenv.isLinux then linux-pam else openpam;
-
   # pam_bioapi ( see http://www.thinkwiki.org/wiki/How_to_enable_the_fingerprint_reader )
 
   pam_ccreds = callPackage ../os-specific/linux/pam_ccreds { };
@@ -13967,11 +14019,6 @@ with pkgs;
 
   prayer = callPackage ../servers/prayer { };
 
-  procps = procps-ng;
-
-  procps-ng = if stdenv.isLinux then callPackage ../os-specific/linux/procps-ng { }
-              else unixtools.procps;
-
   watch = callPackage ../os-specific/linux/procps/watch.nix { };
 
   qemu_kvm = lowPrio (qemu.override { hostCpuOnly = true; });
@@ -14164,75 +14211,10 @@ with pkgs;
 
   usermount = callPackage ../os-specific/linux/usermount { };
 
-  utillinux = if stdenv.isLinux then callPackage ../os-specific/linux/util-linux { }
-              else unixtools.utillinux;
-
-  utillinuxCurses = utillinux;
-
-  utillinuxMinimal = if stdenv.isLinux then appendToName "minimal" (utillinux.override {
-    minimal = true;
-    ncurses = null;
-    perl = null;
-    systemd = null;
-  }) else utillinux;
-
   v4l_utils = qt5.callPackage ../os-specific/linux/v4l-utils { };
 
   vndr = callPackage ../development/tools/vndr { };
 
-  windows = rec {
-    cygwinSetup = callPackage ../os-specific/windows/cygwin-setup { };
-
-    jom = callPackage ../os-specific/windows/jom { };
-
-    w32api = callPackage ../os-specific/windows/w32api {
-      gccCross = gccCrossStageStatic;
-      binutils = binutils;
-    };
-
-    w32api_headers = w32api.override {
-      onlyHeaders = true;
-    };
-
-    mingw_runtime = callPackage ../os-specific/windows/mingwrt {
-      gccCross = gccCrossMingw2;
-      binutils = binutils;
-    };
-
-    mingw_runtime_headers = mingw_runtime.override {
-      onlyHeaders = true;
-    };
-
-    mingw_headers1 = buildEnv {
-      name = "mingw-headers-1";
-      paths = [ w32api_headers mingw_runtime_headers ];
-    };
-
-    mingw_headers2 = buildEnv {
-      name = "mingw-headers-2";
-      paths = [ w32api mingw_runtime_headers ];
-    };
-
-    mingw_headers3 = buildEnv {
-      name = "mingw-headers-3";
-      paths = [ w32api mingw_runtime ];
-    };
-
-    mingw_w64 = callPackage ../os-specific/windows/mingw-w64 {
-      stdenv = crossLibcStdenv;
-    };
-
-    mingw_w64_headers = callPackage ../os-specific/windows/mingw-w64/headers.nix { };
-
-    mingw_w64_pthreads = callPackage ../os-specific/windows/mingw-w64/pthreads.nix { };
-
-    pthreads = callPackage ../os-specific/windows/pthread-w32 {
-      mingw_headers = mingw_headers3;
-    };
-
-    wxMSW = callPackage ../os-specific/windows/wxMSW-2.8 { };
-  };
-
   wirelesstools = callPackage ../os-specific/linux/wireless-tools { };
 
   wpa_supplicant = callPackage ../os-specific/linux/wpa_supplicant { };
@@ -21310,6 +21292,11 @@ with pkgs;
 
   zxcvbn-c = callPackage ../development/libraries/zxcvbn-c { };
 
+  ### END OF all-packages.nix
+  ###
+  ### Everything below this line has not been alphebetized correctly.
+  ### Please move these to the proper place!
+
   snes9x-gtk = callPackage ../misc/emulators/snes9x-gtk { };
 
   openmsx = callPackage ../misc/emulators/openmsx {
@@ -21390,8 +21377,6 @@ with pkgs;
 
   check-uptime = callPackage ../servers/monitoring/plugins/uptime.nix { };
 
-  ghc-standalone-archive = callPackage ../os-specific/darwin/ghc-standalone-archive { inherit (darwin) cctools; };
-
   chrome-gnome-shell = callPackage  ../desktops/gnome-3/extensions/chrome-gnome-shell {};
   messenger-for-desktop = callPackage ../applications/networking/instant-messengers/messenger-for-desktop {};
 
@@ -21413,32 +21398,6 @@ with pkgs;
 
   openfst = callPackage ../development/libraries/openfst {};
 
-  # `recurseIntoAttrs` for sake of hydra, not nix-env
-  tests = recurseIntoAttrs {
-    cc-wrapper = callPackage ../test/cc-wrapper { };
-    cc-wrapper-gcc = callPackage ../test/cc-wrapper { stdenv = gccStdenv; };
-    cc-wrapper-gcc7 = callPackage ../test/cc-wrapper { stdenv = gcc7Stdenv; };
-    cc-wrapper-gcc8 = callPackage ../test/cc-wrapper { stdenv = gcc8Stdenv; };
-    cc-wrapper-clang = callPackage ../test/cc-wrapper { stdenv = llvmPackages.stdenv; };
-    cc-wrapper-libcxx = callPackage ../test/cc-wrapper { stdenv = llvmPackages.libcxxStdenv; };
-    cc-wrapper-clang-39 = callPackage ../test/cc-wrapper { stdenv = llvmPackages_39.stdenv; };
-    cc-wrapper-libcxx-39 = callPackage ../test/cc-wrapper { stdenv = llvmPackages_39.libcxxStdenv; };
-    cc-wrapper-clang-4 = callPackage ../test/cc-wrapper { stdenv = llvmPackages_4.stdenv; };
-    cc-wrapper-libcxx-4 = callPackage ../test/cc-wrapper { stdenv = llvmPackages_4.libcxxStdenv; };
-    cc-wrapper-clang-5 = callPackage ../test/cc-wrapper { stdenv = llvmPackages_5.stdenv; };
-    cc-wrapper-libcxx-5 = callPackage ../test/cc-wrapper { stdenv = llvmPackages_5.libcxxStdenv; };
-    cc-wrapper-clang-6 = callPackage ../test/cc-wrapper { stdenv = llvmPackages_6.stdenv; };
-    cc-wrapper-libcxx-6 = callPackage ../test/cc-wrapper { stdenv = llvmPackages_6.libcxxStdenv; };
-    stdenv-inputs = callPackage ../test/stdenv-inputs { };
-
-    cc-multilib-gcc = callPackage ../test/cc-wrapper/multilib.nix { stdenv = gccMultiStdenv; };
-    cc-multilib-clang = callPackage ../test/cc-wrapper/multilib.nix { stdenv = clangMultiStdenv; };
-
-    macOSSierraShared = callPackage ../test/macos-sierra-shared {};
-  };
-
-  duti = callPackage ../os-specific/darwin/duti {};
-
   dnstracer = callPackage ../tools/networking/dnstracer {
     inherit (darwin) libresolv;
   };
@@ -21459,11 +21418,4 @@ with pkgs;
 
   teseq = callPackage ../applications/misc/teseq {  };
 
-  # Unix tools
-  unixtools = recurseIntoAttrs (callPackages ./unix-tools.nix { });
-  inherit (unixtools) hexdump ps logger eject umount
-                      mount wall hostname more sysctl;
-
-  inherit (recurseIntoAttrs (callPackages ../os-specific/bsd { }))
-          netbsd;
 }
diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
deleted file mode 100644
index d2d41792c461..000000000000
--- a/pkgs/top-level/darwin-packages.nix
+++ /dev/null
@@ -1,80 +0,0 @@
-{ buildPackages, pkgs, targetPackages
-, darwin, stdenv, callPackage, callPackages, newScope
-}:
-
-let
-  apple-source-releases = callPackage ../os-specific/darwin/apple-source-releases { };
-in
-
-(apple-source-releases // {
-
-  callPackage = newScope (darwin.apple_sdk.frameworks // darwin);
-
-  apple_sdk = callPackage ../os-specific/darwin/apple-sdk { };
-
-  binutils-unwrapped = callPackage ../os-specific/darwin/binutils {
-    inherit (darwin) cctools;
-    inherit (pkgs) binutils-unwrapped;
-  };
-
-  binutils = pkgs.wrapBintoolsWith {
-    libc =
-      if pkgs.targetPlatform != pkgs.hostPlatform
-      then pkgs.libcCross
-      else pkgs.stdenv.cc.libc;
-    bintools = darwin.binutils-unwrapped;
-  };
-
-  cctools = callPackage ../os-specific/darwin/cctools/port.nix {
-    inherit (darwin) libobjc maloader;
-    stdenv = if stdenv.isDarwin then stdenv else pkgs.libcxxStdenv;
-    libcxxabi = pkgs.libcxxabi;
-    xctoolchain = darwin.xcode.toolchain;
-  };
-
-  cf-private = callPackage ../os-specific/darwin/cf-private {
-    inherit (apple-source-releases) CF;
-    inherit (darwin) osx_private_sdk;
-  };
-
-  DarwinTools = callPackage ../os-specific/darwin/DarwinTools { };
-
-  maloader = callPackage ../os-specific/darwin/maloader {
-    inherit (darwin) opencflite;
-  };
-
-  insert_dylib = callPackage ../os-specific/darwin/insert_dylib { };
-
-  iosSdkPkgs = darwin.callPackage ../os-specific/darwin/ios-sdk-pkgs {
-    buildIosSdk = buildPackages.darwin.iosSdkPkgs.sdk;
-    targetIosSdkPkgs = targetPackages.darwin.iosSdkPkgs;
-    inherit (pkgs.llvmPackages) clang-unwrapped;
-  };
-
-  libobjc = apple-source-releases.objc4;
-  
-  lsusb = callPackage ../os-specific/darwin/lsusb { };
-
-  opencflite = callPackage ../os-specific/darwin/opencflite { };
-
-  osx_private_sdk = callPackage ../os-specific/darwin/osx-private-sdk { };
-
-  security_tool = darwin.callPackage ../os-specific/darwin/security-tool {
-    Security-framework = darwin.apple_sdk.frameworks.Security;
-  };
-
-  stubs = callPackages ../os-specific/darwin/stubs { };
-
-  trash = callPackage ../os-specific/darwin/trash { inherit (darwin.apple_sdk) frameworks; };
-
-  usr-include = callPackage ../os-specific/darwin/usr-include { };
-
-  xcode = callPackage ../os-specific/darwin/xcode { };
-
-  CoreSymbolication = callPackage ../os-specific/darwin/CoreSymbolication { };
-
-  swift-corelibs = callPackages ../os-specific/darwin/swift-corelibs { };
-
-  darling = callPackage ../os-specific/darwin/darling/default.nix { };
-
-})
