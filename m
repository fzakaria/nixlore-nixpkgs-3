From: "Sivert Berg" <code@trev.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] chromium: Support building with NaCl
Date: Mon, 29 Jun 2015 15:45:23 +0000
Message-ID: <8560.patch.5dd1af43b946@nixpkgs.nixlore.dev>
In-Reply-To: <8560@nixpkgs.nixlore.dev>
References: <8560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8560/commits/5dd1af43b946e654a4e0c543a493bdd174a7a555
X-GitHub-Login: sivertb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commits adds a new 'config.chromium.enableNaCl' option that makes
it possible to build chromium with native client support enabled.

The NaCl and PNaCl toolchains are required to build chromium with NaCl
support. These are not part of the downloaded tarball, and must be
built as a separate derivation.

'common.nix' linkes the toolchains into place if 'enableNaCl' is true.
It's also been changed to do stripping manually, to avoid stripping the
nacl_irt_*.nexe file, as this results in a segfault when trying to run
NaCl apps.
---
 .../networking/browsers/chromium/browser.nix  |  17 ++-
 .../networking/browsers/chromium/common.nix   |   7 ++
 .../networking/browsers/chromium/default.nix  |   4 +-
 .../0001-Do-not-write-REV-file.patch          |  28 +++++
 ...002-Do-not-build-unsandboxed-runtime.patch |  49 ++++++++
 ...acl-build.sh-work-with-host-compiler.patch | 119 ++++++++++++++++++
 .../native-client/0004-Do-not-get-GDB.patch   |  38 ++++++
 .../chromium/native-client/default.nix        |  58 +++++++++
 .../browsers/chromium/native-client/repos     |  13 ++
 .../chromium/native-client/sources.nix        | 113 +++++++++++++++++
 .../browsers/chromium/native-client/update.sh | 113 +++++++++++++++++
 .../chromium/patches/remove_libgcc_eh.patch   |  10 ++
 .../patches/translator_permission.patch       |  20 +++
 pkgs/top-level/all-packages.nix               |   1 +
 14 files changed, 588 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/applications/networking/browsers/chromium/native-client/0001-Do-not-write-REV-file.patch
 create mode 100644 pkgs/applications/networking/browsers/chromium/native-client/0002-Do-not-build-unsandboxed-runtime.patch
 create mode 100644 pkgs/applications/networking/browsers/chromium/native-client/0003-Make-pnacl-build.sh-work-with-host-compiler.patch
 create mode 100644 pkgs/applications/networking/browsers/chromium/native-client/0004-Do-not-get-GDB.patch
 create mode 100644 pkgs/applications/networking/browsers/chromium/native-client/default.nix
 create mode 100644 pkgs/applications/networking/browsers/chromium/native-client/repos
 create mode 100644 pkgs/applications/networking/browsers/chromium/native-client/sources.nix
 create mode 100755 pkgs/applications/networking/browsers/chromium/native-client/update.sh
 create mode 100644 pkgs/applications/networking/browsers/chromium/patches/remove_libgcc_eh.patch
 create mode 100644 pkgs/applications/networking/browsers/chromium/patches/translator_permission.patch

diff --git a/pkgs/applications/networking/browsers/chromium/browser.nix b/pkgs/applications/networking/browsers/chromium/browser.nix
index fe21642373ef..bb1697a83f0c 100644
--- a/pkgs/applications/networking/browsers/chromium/browser.nix
+++ b/pkgs/applications/networking/browsers/chromium/browser.nix
@@ -1,4 +1,4 @@
-{ stdenv, mkChromiumDerivation, channel }:
+{ stdenv, mkChromiumDerivation, channel, enableNaCl }:
 
 with stdenv.lib;
 
@@ -7,13 +7,28 @@ mkChromiumDerivation (base: rec {
   packageName = "chromium";
   buildTargets = [ "mksnapshot" "chrome_sandbox" "chrome" ];
 
+  # Trying to run NaCl apps with a stripped nacl_irt_*.nexe file results in a
+  # segfault. We therefore disable stripping here and manually strip the
+  # binaries when they're copied.
+  dontStrip = true;
+
   installPhase = ''
     mkdir -p "$libExecPath"
     cp -v "$buildPath/"*.pak "$buildPath/"*.bin "$libExecPath/"
     cp -v "$buildPath/icudtl.dat" "$libExecPath/"
     cp -vLR "$buildPath/locales" "$buildPath/resources" "$libExecPath/"
     cp -v "$buildPath/chrome" "$libExecPath/$packageName"
+    strip -S "$libExecPath/$packageName"
     cp -v "$buildPath/chrome_sandbox" "$libExecPath/chrome-sandbox"
+    strip -S "$libExecPath/chrome-sandbox"
+
+    ${optionalString enableNaCl ''
+      cp -v "$buildPath/nacl_helper" "$libExecPath/"
+      strip -S "$libExecPath/nacl_helper"
+      cp -v "$buildPath/nacl_helper_bootstrap" "$libExecPath/"
+      strip -S "$libExecPath/nacl_helper_bootstrap"
+      cp -v "$buildPath/"nacl_irt_*.nexe "$libExecPath/"
+    ''}
 
     mkdir -vp "$out/share/man/man1"
     cp -v "$buildPath/chrome.1" "$out/share/man/man1/$packageName.1"
diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index 997551f3fae2..c8094307db51 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -31,6 +31,7 @@
 , hiDPISupport ? false
 
 , upstream-info
+, nacl-toolchain
 }:
 
 buildFun:
@@ -128,6 +129,8 @@ let
 
     patches = [
       ./patches/widevine.patch
+      ./patches/translator_permission.patch
+      ./patches/remove_libgcc_eh.patch
       (if versionOlder version "52.0.0.0"
        then ./patches/nix_plugin_paths_50.patch
        else ./patches/nix_plugin_paths_52.patch)
@@ -151,6 +154,8 @@ let
     '' + optionalString (versionAtLeast version "52.0.0.0") ''
       sed -i -re 's/([^:])\<(isnan *\()/\1std::\2/g' \
         third_party/pdfium/xfa/fxbarcode/utils.h
+    '' + optionalString enableNaCl ''
+      ln -s ${nacl-toolchain} native_client/toolchain
     '';
 
     gypFlags = mkGypFlags (gypFlagsUseSystemLibs // {
@@ -192,6 +197,8 @@ let
     } // optionalAttrs (stdenv.system == "i686-linux") {
       target_arch = "ia32";
       python_arch = "ia32";
+    } // optionalAttrs enableNaCl {
+      disable_glibc = true;
     } // (extraAttrs.gypFlags or {}));
 
     configurePhase = ''
diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
index 51493fb46557..238e2b51b738 100644
--- a/pkgs/applications/networking/browsers/chromium/default.nix
+++ b/pkgs/applications/networking/browsers/chromium/default.nix
@@ -21,13 +21,15 @@ let
   chromium = {
     upstream-info = (callPackage ./update.nix {}).getChannel channel;
 
+    nacl-toolchain = callPackage ./native-client {};
+
     mkChromiumDerivation = callPackage ./common.nix {
       inherit enableSELinux enableNaCl enableHotwording gnomeSupport
               gnomeKeyringSupport proprietaryCodecs cupsSupport pulseSupport
               hiDPISupport;
     };
 
-    browser = callPackage ./browser.nix { inherit channel; };
+    browser = callPackage ./browser.nix { inherit channel enableNaCl; };
 
     plugins = callPackage ./plugins.nix {
       inherit enablePepperFlash enableWideVine;
diff --git a/pkgs/applications/networking/browsers/chromium/native-client/0001-Do-not-write-REV-file.patch b/pkgs/applications/networking/browsers/chromium/native-client/0001-Do-not-write-REV-file.patch
new file mode 100644
index 000000000000..64df7334a9c6
--- /dev/null
+++ b/pkgs/applications/networking/browsers/chromium/native-client/0001-Do-not-write-REV-file.patch
@@ -0,0 +1,28 @@
+From 5d085bffea9be1045580bf58edb70322767ddc00 Mon Sep 17 00:00:00 2001
+From: Sivert Berg <code@trev.is>
+Date: Tue, 24 May 2016 16:40:21 +0200
+Subject: [PATCH 1/4] Do not write REV file
+
+---
+ toolchain_build/toolchain_build_pnacl.py | 5 -----
+ 1 file changed, 5 deletions(-)
+
+diff --git a/toolchain_build/toolchain_build_pnacl.py b/toolchain_build/toolchain_build_pnacl.py
+index 83358d1..89f7567 100755
+--- a/toolchain_build/toolchain_build_pnacl.py
++++ b/toolchain_build/toolchain_build_pnacl.py
+@@ -1037,11 +1037,6 @@ def Metadata(revisions, is_canonical):
+               command.Copy('%(readme)s', os.path.join('%(output)s', 'README')),
+               command.WriteData(str(FEATURE_VERSION),
+                                 os.path.join('%(output)s', 'FEATURE_VERSION')),
+-              command.Runnable(None, pnacl_commands.WriteREVFile,
+-                               os.path.join('%(output)s', 'REV'),
+-                               GIT_BASE_URL,
+-                               GIT_REPOS,
+-                               revisions),
+           ],
+       }
+   }
+-- 
+2.4.0
+
diff --git a/pkgs/applications/networking/browsers/chromium/native-client/0002-Do-not-build-unsandboxed-runtime.patch b/pkgs/applications/networking/browsers/chromium/native-client/0002-Do-not-build-unsandboxed-runtime.patch
new file mode 100644
index 000000000000..905dc20dd2f6
--- /dev/null
+++ b/pkgs/applications/networking/browsers/chromium/native-client/0002-Do-not-build-unsandboxed-runtime.patch
@@ -0,0 +1,49 @@
+From 8ad16768970867de7d1a0080844f7afbb6967c8d Mon Sep 17 00:00:00 2001
+From: Sivert Berg <code@trev.is>
+Date: Tue, 24 May 2016 16:41:16 +0200
+Subject: [PATCH 2/4] Do not build unsandboxed runtime
+
+---
+ toolchain_build/toolchain_build_pnacl.py | 19 -------------------
+ 1 file changed, 19 deletions(-)
+
+diff --git a/toolchain_build/toolchain_build_pnacl.py b/toolchain_build/toolchain_build_pnacl.py
+index 89f7567..c4acd5d 100755
+--- a/toolchain_build/toolchain_build_pnacl.py
++++ b/toolchain_build/toolchain_build_pnacl.py
+@@ -1270,17 +1270,6 @@ def GetUploadPackageTargets():
+     if os_name != 'win':
+       host_packages[os_name].append('libcxx_%s' % legal_triple)
+ 
+-  # Unsandboxed target IRT libraries
+-  for os_name in ['linux', 'mac']:
+-    legal_triple = pynacl.gsd_storage.LegalizeName('x86-32-' + os_name)
+-    host_packages[os_name].append('unsandboxed_runtime_%s' % legal_triple)
+-  for os_name in ['linux']:
+-    legal_triple = pynacl.gsd_storage.LegalizeName('arm-' + os_name)
+-    host_packages[os_name].append('unsandboxed_runtime_%s' % legal_triple)
+-  for os_name in ['linux']:
+-    legal_triple = pynacl.gsd_storage.LegalizeName('x86-64-' + os_name)
+-    host_packages[os_name].append('unsandboxed_runtime_%s' % legal_triple)
+-
+   for os_name, os_packages in host_packages.iteritems():
+     package_target = '%s_x86' % pynacl.platform.GetOS(os_name)
+     package_targets[package_target] = {}
+@@ -1422,14 +1411,6 @@ def main():
+                     ['le32'] + DIRECT_TO_NACL_ARCHES))
+     packages.update(pnacl_targetlibs.SDKLibs('le32', is_canonical,
+         ['pnacl_native_clang_driver=1'] if args.native_clang_driver else []))
+-    unsandboxed_runtime_canonical = is_canonical or pynacl.platform.IsMac()
+-    packages.update(pnacl_targetlibs.UnsandboxedRuntime(
+-        'x86-32-%s' % pynacl.platform.GetOS(), unsandboxed_runtime_canonical))
+-    if pynacl.platform.IsLinux():
+-      packages.update(pnacl_targetlibs.UnsandboxedRuntime(
+-          'arm-%s' % pynacl.platform.GetOS(), unsandboxed_runtime_canonical))
+-      packages.update(pnacl_targetlibs.UnsandboxedRuntime(
+-          'x86-64-%s' % pynacl.platform.GetOS(), unsandboxed_runtime_canonical))
+ 
+   if args.build_sbtc and not args.pnacl_in_pnacl:
+     packages.update(pnacl_sandboxed_translator.SandboxedTranslators(
+-- 
+2.4.0
+
diff --git a/pkgs/applications/networking/browsers/chromium/native-client/0003-Make-pnacl-build.sh-work-with-host-compiler.patch b/pkgs/applications/networking/browsers/chromium/native-client/0003-Make-pnacl-build.sh-work-with-host-compiler.patch
new file mode 100644
index 000000000000..e1de3d816c5e
--- /dev/null
+++ b/pkgs/applications/networking/browsers/chromium/native-client/0003-Make-pnacl-build.sh-work-with-host-compiler.patch
@@ -0,0 +1,119 @@
+From 5990e31bd232ae7da9dbe2bb8dc0357907362105 Mon Sep 17 00:00:00 2001
+From: Sivert Berg <code@trev.is>
+Date: Tue, 24 May 2016 16:45:17 +0200
+Subject: [PATCH 3/4] Make pnacl/build.sh work with host compiler
+
+---
+ pnacl/build.sh | 29 ++++++++++++-----------------
+ 1 file changed, 12 insertions(+), 17 deletions(-)
+
+diff --git a/pnacl/build.sh b/pnacl/build.sh
+index fecf1f8..634b0a8 100755
+--- a/pnacl/build.sh
++++ b/pnacl/build.sh
+@@ -111,12 +111,12 @@ readonly PNACL_CXXFILT="${BINUTILS_INSTALL_DIR}/bin/${REAL_CROSS_TARGET}-c++filt
+ readonly ILLEGAL_TOOL="${INSTALL_BIN}"/pnacl-illegal
+ 
+ # Tools for building the LLVM BuildTools in the translator build
+-readonly HOST_CLANG_PATH="${GCLIENT_ROOT}/third_party/llvm-build/Release+Asserts/bin"
+-readonly HOST_CLANG="${HOST_CLANG_PATH}/clang"
++readonly HOST_CLANG_PATH="${NIX_CC}/bin"
++readonly HOST_CLANG="${HOST_CLANG_PATH}/gcc"
+ # Use toolchain_build's libcxx install directory instead of ${INSTALL_ROOT}/lib
+ # because the latter also has the LLVM shared libs in it, and given how stupid
+ # the LLVM BuildTools build is, who knows what would happen if it found those.
+-readonly HOST_LIBCXX="${NACL_ROOT}/toolchain_build/out/libcxx_x86_64_linux_install"
++readonly HOST_LIBCXX="${NACL_ROOT}/toolchain_build/out/libcxx_x86_64_install"
+ 
+ # For a production (release) build, we want the sandboxed
+ # translator to only contain the code needed to handle
+@@ -253,7 +253,7 @@ llvm-sb-setup() {
+     NM="${PNACL_NM}" \
+     RANLIB="${PNACL_RANLIB}" \
+     BUILD_CC="${HOST_CLANG}" \
+-    BUILD_CXX="${HOST_CLANG}++")
++    BUILD_CXX="${HOST_CLANG_PATH}/g++")
+ }
+ 
+ #+-------------------------------------------------------------------------
+@@ -335,8 +335,6 @@ llvm-sb-configure() {
+   # Similar with getrlimit/setrlimit where struct rlimit isn't defined.
+   RunWithLog \
+       ${LLVM_SB_LOG_PREFIX}.configure \
+-      env -i \
+-      PATH="/usr/bin:/bin" \
+       ${srcdir}/configure \
+         "${LLVM_SB_CONFIGURE_ENV[@]}" \
+         --prefix=${installdir} \
+@@ -350,7 +348,7 @@ llvm-sb-configure() {
+         --enable-shared=no \
+         --disable-jit \
+         --enable-optimized \
+-        --enable-libcpp \
++        --disable-compiler-version-checks \
+         --target=${CROSS_TARGET_ARM} \
+         llvm_cv_link_use_export_dynamic=no \
+         ac_cv_func_getrusage=no \
+@@ -374,7 +372,7 @@ llvm-sb-make() {
+   # The LLVM sandboxed build uses the normally-disallowed external
+   # function __nacl_get_arch().  Allow that for now.
+   RunWithLog ${LLVM_SB_LOG_PREFIX}.make \
+-      env -i PATH="/usr/bin:/bin:${HOST_CLANG_PATH}" \
++      env \
+       LDFLAGS="-Wl,-plugin-opt=no-finalize -Wl,-plugin-opt=no-abi-verify" \
+       LD_LIBRARY_PATH="${HOST_LIBCXX}/lib" \
+       ONLY_TOOLS="${tools_to_build}" \
+@@ -383,9 +381,10 @@ llvm-sb-make() {
+       NO_DEAD_STRIP=1 \
+       VERBOSE=1 \
+       SUBZERO_SRC_ROOT="${TC_SRC_SUBZERO}" \
++      CXXFLAGS="-I${INSTALL_ROOT}/le32-nacl/include/c++/v1" \
+       BUILD_CC="${HOST_CLANG}" \
+-      BUILD_CXX="${HOST_CLANG}++" \
+-      BUILD_CXXFLAGS="-stdlib=libc++ -I${HOST_LIBCXX}/include/c++/v1" \
++      BUILD_CXX="${HOST_CLANG_PATH}/g++" \
++      BUILD_CXXFLAGS="" \
+       BUILD_LDFLAGS="-L${HOST_LIBCXX}/lib" \
+       ${export_dyn_env} \
+       make ${MAKE_OPTS} tools-only
+@@ -605,8 +604,7 @@ binutils-gold-sb-configure() {
+   StepBanner "GOLD-NATIVE-SB" "Dir [$(pwd)]"
+   local log_prefix="binutils-gold.sb.${arch}"
+   RunWithLog "${log_prefix}".configure \
+-    env -i \
+-    PATH="/usr/bin:/bin" \
++    env \
+     "${configure_env[@]}" \
+     ${srcdir}/libiberty/configure --prefix="${installbin}" \
+     --host=${target} \
+@@ -623,10 +621,9 @@ binutils-gold-sb-configure() {
+   # Disable readv. We have a stub for it, but not the accompanying headers
+   # in newlib, like sys/uio.h to actually compile with it.
+   RunWithLog "${log_prefix}".configure \
+-    env -i \
+-    PATH="/usr/bin:/bin" \
++    env \
+     "${configure_env[@]}" \
+-    CXXFLAGS="" \
++    CXXFLAGS="-I${INSTALL_ROOT}/le32-nacl/include/c++/v1" \
+     CFLAGS="" \
+     LDFLAGS="-Wl,-plugin-opt=no-finalize -Wl,-plugin-opt=no-abi-verify" \
+     ac_cv_search_zlibVersion=no \
+@@ -671,14 +668,12 @@ binutils-gold-sb-make() {
+   spushd "${objdir}/libiberty"
+ 
+   RunWithLog "binutils-gold.liberty.sb.${arch}".make \
+-      env -i PATH="/usr/bin:/bin" \
+       make ${MAKE_OPTS}
+   spopd
+ 
+   StepBanner "GOLD-NATIVE-SB" "Make (gold) ${arch}"
+   spushd "${objdir}/gold"
+   RunWithLog "binutils-gold.sb.${arch}".make \
+-      env -i PATH="/usr/bin:/bin" \
+       make ${MAKE_OPTS} ld-new
+   spopd
+ 
+-- 
+2.4.0
+
diff --git a/pkgs/applications/networking/browsers/chromium/native-client/0004-Do-not-get-GDB.patch b/pkgs/applications/networking/browsers/chromium/native-client/0004-Do-not-get-GDB.patch
new file mode 100644
index 000000000000..c0da19cb6872
--- /dev/null
+++ b/pkgs/applications/networking/browsers/chromium/native-client/0004-Do-not-get-GDB.patch
@@ -0,0 +1,38 @@
+From dba1c06bf430b88c216c2a58afe0bd71189ab6ea Mon Sep 17 00:00:00 2001
+From: Sivert Berg <code@trev.is>
+Date: Tue, 24 May 2016 20:06:01 +0200
+Subject: [PATCH 4/4] Do not get GDB
+
+While building the x86 sdb libs it tries to copy the GDB from the glibc
+toolchains. We do not have these toolchains, so skip that step.
+---
+ site_scons/site_tools/naclsdk.py | 13 -------------
+ 1 file changed, 13 deletions(-)
+
+diff --git a/site_scons/site_tools/naclsdk.py b/site_scons/site_tools/naclsdk.py
+index 587a183..9fd0188 100755
+--- a/site_scons/site_tools/naclsdk.py
++++ b/site_scons/site_tools/naclsdk.py
+@@ -683,19 +683,6 @@ def generate(env):
+   else:
+     _SetEnvForNativeSdk(env, root)
+ 
+-  if (env.Bit('bitcode') or env.Bit('nacl_clang')) and env.Bit('build_x86'):
+-    # Get GDB from the nacl-gcc glibc toolchain even when using PNaCl.
+-    # TODO(mseaborn): We really want the nacl-gdb binary to be in a
+-    # separate tarball from the nacl-gcc toolchain, then this step
+-    # will not be necessary.
+-    # See http://code.google.com/p/nativeclient/issues/detail?id=2773
+-    temp_env = env.Clone()
+-    temp_env.ClearBits('bitcode', 'nacl_clang')
+-    temp_env.SetBits('nacl_glibc')
+-    temp_root = temp_env.GetToolchainDir()
+-    _SetEnvForNativeSdk(temp_env, temp_root)
+-    env.Replace(GDB=temp_env['GDB'])
+-
+   env.Prepend(LIBPATH='${NACL_SDK_LIB}')
+ 
+   # Install our scanner for (potential) linker scripts.
+-- 
+2.4.0
+
diff --git a/pkgs/applications/networking/browsers/chromium/native-client/default.nix b/pkgs/applications/networking/browsers/chromium/native-client/default.nix
new file mode 100644
index 000000000000..f4c352974c53
--- /dev/null
+++ b/pkgs/applications/networking/browsers/chromium/native-client/default.nix
@@ -0,0 +1,58 @@
+{ stdenv
+, callPackage
+, python
+, texinfo
+, flex
+, bison
+, perl
+, groff
+, cmake
+, git
+}:
+let
+  sources = callPackage ./sources.nix {};
+  src = sources.sources.native_client;
+  patches = [
+    ./0001-Do-not-write-REV-file.patch
+    ./0002-Do-not-build-unsandboxed-runtime.patch
+    ./0003-Make-pnacl-build.sh-work-with-host-compiler.patch
+    ./0004-Do-not-get-GDB.patch
+  ];
+in stdenv.mkDerivation {
+  name = "nacl-toolchain-${sources.revision}";
+
+  buildInputs = [ python texinfo flex bison perl groff cmake git ];
+
+  buildCommand = sources.copySources +
+  ''
+    cd native_client
+
+    ${stdenv.lib.concatStringsSep "\n" (map (patch: "patch -p1 < ${patch}") patches)}
+
+    env PNACL_CONCURRENCY=$NIX_BUILD_CORES \
+    toolchain_build/toolchain_build_pnacl.py \
+      --verbose \
+      --clobber \
+      --gcc \
+      --no-use-cached-results \
+      --no-use-remote-cache \
+      --no-nacl-gcc \
+      --build-sbtc
+
+    mkdir $out
+
+    build/package_version/package_version.py \
+      --packages pnacl_newlib \
+      --tar-dir toolchain_build/out/packages \
+      --dest-dir $out \
+      extract \
+      --skip-missing
+
+    build/package_version/package_version.py \
+      --packages pnacl_translator \
+      --tar-dir toolchain_build/out/packages \
+      --dest-dir $out \
+      extract \
+      --skip-missing
+  '';
+}
diff --git a/pkgs/applications/networking/browsers/chromium/native-client/repos b/pkgs/applications/networking/browsers/chromium/native-client/repos
new file mode 100644
index 000000000000..aaf421b6a21f
--- /dev/null
+++ b/pkgs/applications/networking/browsers/chromium/native-client/repos
@@ -0,0 +1,13 @@
+<url>                                                                 <type>      <name>          <src-dir>
+https://chromium.googlesource.com/breakpad/breakpad.git               deps        breakpad        breakpad
+https://chromium.googlesource.com/native_client/src/third_party.git   deps        third_party     third_party
+https://chromium.googlesource.com/native_client/nacl-binutils.git     component   binutils        binutils
+https://chromium.googlesource.com/native_client/nacl-binutils.git     component   binutils_x86    binutils-x86
+https://chromium.googlesource.com/native_client/pnacl-clang.git       component   clang           clang
+https://chromium.googlesource.com/native_client/pnacl-llvm.git        component   llvm            llvm
+https://chromium.googlesource.com/native_client/pnacl-gcc.git         component   gcc             pnacl-gcc
+https://chromium.googlesource.com/native_client/pnacl-libcxx.git      component   libcxx          libcxx
+https://chromium.googlesource.com/native_client/pnacl-libcxxabi.git   component   libcxxabi       libcxxabi
+https://chromium.googlesource.com/native_client/nacl-newlib.git       component   nacl_newlib     pnacl-newlib
+https://chromium.googlesource.com/native_client/pnacl-compiler-rt.git component   compiler_rt     compiler-rt
+https://chromium.googlesource.com/native_client/pnacl-subzero.git     component   subzero         subzero
diff --git a/pkgs/applications/networking/browsers/chromium/native-client/sources.nix b/pkgs/applications/networking/browsers/chromium/native-client/sources.nix
new file mode 100644
index 000000000000..9a428aa14e21
--- /dev/null
+++ b/pkgs/applications/networking/browsers/chromium/native-client/sources.nix
@@ -0,0 +1,113 @@
+{ fetchgit
+}:
+rec {
+  revision = "5e296cb4749c3b48653eb6e5888947ad4aa86d3a";
+  sources = {
+    native_client = fetchgit
+    {
+      "url" = "https://chromium.googlesource.com/native_client/src/native_client.git";
+      "rev" = "5e296cb4749c3b48653eb6e5888947ad4aa86d3a";
+      "sha256" = "1y4hg9rbx975ryv3g3znlljc0hih3zx58hrsiznrhjcyvx9v6kfd";
+    };
+    breakpad = fetchgit
+    {
+      "url" = "https://chromium.googlesource.com/breakpad/breakpad.git";
+      "rev" = "5f638d532312685548d5033618c8a36f73302d0a";
+      "sha256" = "02ysq9pjkhkka7kvq8x3979xwfc14cqfhzm1k5bq89a8bg0a71z0";
+    };
+    third_party = fetchgit
+    {
+      "url" = "https://chromium.googlesource.com/native_client/src/third_party.git";
+      "rev" = "d4e38e5faf600b39649025e5605d6e7f94518ea7";
+      "sha256" = "1pg5fshw68casrxmd7dx821fx79azj6vrxrmq1zsmp8wp4d2z2kf";
+    };
+    binutils = fetchgit
+    {
+      "url" = "https://chromium.googlesource.com/native_client/nacl-binutils.git";
+      "rev" = "03d37f8de86d6f876979760502021c003523bdef";
+      "sha256" = "0az6d2zvi0aizjbf0pjgwr1nm3vzs1njbj694d58x8d5xl9bkwvn";
+    };
+    binutils_x86 = fetchgit
+    {
+      "url" = "https://chromium.googlesource.com/native_client/nacl-binutils.git";
+      "rev" = "1d8592cc9f02cc9aeaef992c296376a8fd4c8761";
+      "sha256" = "1gg3j04v005g1bg3h7iahk3gsylrhyxd6bfa74gfkp2nzfbxcdp4";
+    };
+    clang = fetchgit
+    {
+      "url" = "https://chromium.googlesource.com/native_client/pnacl-clang.git";
+      "rev" = "ce163fdd0f16b4481e5cf77a16d45e9b4dc8300e";
+      "sha256" = "153jmza9aq1nvk04hvsj99vq57h5agr417glm79zfrgp8drzy2an";
+    };
+    llvm = fetchgit
+    {
+      "url" = "https://chromium.googlesource.com/native_client/pnacl-llvm.git";
+      "rev" = "83991f993fea6cd9c515df12c3270ab9c0746215";
+      "sha256" = "12yja782z6dqfq46c6011fssvx3lypdgpjvmza5qalkd0i5ap9p6";
+    };
+    gcc = fetchgit
+    {
+      "url" = "https://chromium.googlesource.com/native_client/pnacl-gcc.git";
+      "rev" = "574429118e460375c377728420c43aad4a3103dc";
+      "sha256" = "058gpiwziz0flpj0h3x0bdv2gi1wbjm9nybl34f0wf6rllbnapvf";
+    };
+    libcxx = fetchgit
+    {
+      "url" = "https://chromium.googlesource.com/native_client/pnacl-libcxx.git";
+      "rev" = "91a5433c0c5e891098987276f3c6e98fe5c1b86a";
+      "sha256" = "1rsnvpvd901yzfqkn7l5990mpg0z01v15yfck2b5wpw66w2i4vz7";
+    };
+    libcxxabi = fetchgit
+    {
+      "url" = "https://chromium.googlesource.com/native_client/pnacl-libcxxabi.git";
+      "rev" = "de05b63efeb5df83abe927c08f330c35995c82a7";
+      "sha256" = "0phbw6c999mpbx0cyw7g3xjf4crk0l2ng5s9h135lkxc54viwa2f";
+    };
+    nacl_newlib = fetchgit
+    {
+      "url" = "https://chromium.googlesource.com/native_client/nacl-newlib.git";
+      "rev" = "784956835fd318fa64e513ead7774d897386a7be";
+      "sha256" = "18aw53jkz5llynr04gisdzdggwapvp7pksg31w40crbvj02vznjb";
+    };
+    compiler_rt = fetchgit
+    {
+      "url" = "https://chromium.googlesource.com/native_client/pnacl-compiler-rt.git";
+      "rev" = "9ded361c356ebc38a115e8134b8f7ca4f1d61eb0";
+      "sha256" = "0y1rkbnrjgg1711yvm2hr5pnbb943nbwmiwn56051n4ybvly321n";
+    };
+    subzero = fetchgit
+    {
+      "url" = "https://chromium.googlesource.com/native_client/pnacl-subzero.git";
+      "rev" = "c2ee36a65cb3ea176210301bb73dfda97ef229c9";
+      "sha256" = "1242gn4dyqnbcvm1s4zj0n9kzdphmm97k1rp8ds5i8vqjrrwrr42";
+    };
+  };
+  copySources = ''
+    cp -prd ${sources.native_client} native_client
+    chmod +wx native_client/toolchain_build
+    mkdir native_client/toolchain_build/src
+
+    ln -s ${sources.breakpad} breakpad
+    ln -s ${sources.third_party} third_party
+    cp -prd ${sources.binutils} native_client/toolchain_build/src/binutils
+    cp -prd ${sources.binutils_x86} native_client/toolchain_build/src/binutils-x86
+    cp -prd ${sources.clang} native_client/toolchain_build/src/clang
+    cp -prd ${sources.llvm} native_client/toolchain_build/src/llvm
+    cp -prd ${sources.gcc} native_client/toolchain_build/src/pnacl-gcc
+    cp -prd ${sources.libcxx} native_client/toolchain_build/src/libcxx
+    cp -prd ${sources.libcxxabi} native_client/toolchain_build/src/libcxxabi
+    cp -prd ${sources.nacl_newlib} native_client/toolchain_build/src/pnacl-newlib
+    cp -prd ${sources.compiler_rt} native_client/toolchain_build/src/compiler-rt
+    cp -prd ${sources.subzero} native_client/toolchain_build/src/subzero
+
+    chmod -R u+w native_client
+    patchShebangs native_client
+
+    native_client/src/trusted/service_runtime/export_header.py \
+        native_client/src/trusted/service_runtime/include \
+        native_client/toolchain_build/src/pnacl-newlib/newlib/libc/sys/nacl
+
+    cp native_client/src/untrusted/pthread/pthread.h native_client/toolchain_build/src/pnacl-newlib/newlib/libc/include/
+    cp native_client/src/untrusted/pthread/semaphore.h native_client/toolchain_build/src/pnacl-newlib/newlib/libc/include/
+  '';
+}
diff --git a/pkgs/applications/networking/browsers/chromium/native-client/update.sh b/pkgs/applications/networking/browsers/chromium/native-client/update.sh
new file mode 100755
index 000000000000..11985fea1d1e
--- /dev/null
+++ b/pkgs/applications/networking/browsers/chromium/native-client/update.sh
@@ -0,0 +1,113 @@
+#!/bin/sh -e
+
+usage() {
+    >&2 cat << EOF
+Usage: ./update.sh [rev] > sources.nix
+where [rev] is the git revision of the native_client tree.
+
+The script will use 'nix-prefetch-git' to get the native_client source tree,
+along with its hash. It will then look at the 'pnacl/COMPONENT_REVISIONS' file
+in this tree to figure out the revisions of the other git repositories it needs
+to pull in, and prefetches those as well. The output of this script can be used
+as a new 'sources.nix'.
+EOF
+}
+
+prefetch() {
+    local name=$1
+    local git_url=$2
+    local git_rev=$3
+    local out_dir_var=$4
+
+    local stdout=$(mktemp)
+    local stderr=$(mktemp)
+
+    # The output of nix-prefetch-git is in JSON format. The sed expression
+    # below converts it into a nix-expression by:
+    #   * adding a ; after the dictionary (s/}/};/)
+    #   * replacing , after a dictionary entry with ; (s/,/;/)
+    #   * replacing : in a dictionary entry with = (s/:/ =/)
+    #   * adding a ; after the last dictionary entry (s/"$/";/)
+    nix-prefetch-git $git_url $git_rev \
+        2> $stderr \
+        | grep -v date \
+        | sed 's/}/};/;s/,/;/;s/:/ =/;s/"$/";/' \
+        > $stdout
+
+    echo "    $name = fetchgit"
+    cat $stdout | sed 's/^/    /'
+
+    if [ -n "$out_dir_var" ]
+    then
+        local out_dir=$(grep "path is " $stderr | sed 's/path is //')
+        eval $out_dir_var="'$out_dir'"
+    fi
+
+    rm $stdout
+    rm $stderr
+}
+
+if [ $# -ne 1 ]
+then
+    usage
+    exit 1
+fi
+
+rev=$1
+url=https://chromium.googlesource.com/native_client/src/native_client.git
+
+echo "{ fetchgit"
+echo "}:"
+echo "rec {"
+echo "  revision = \"$rev\";"
+echo "  sources = {"
+
+prefetch native_client $url $rev out
+
+tail -n +2 repos | while read line
+do
+    url=$(echo $line | awk '{ print $1 }')
+    typ=$(echo $line | awk '{ print $2 }')
+    name=$(echo $line | awk '{ print $3 }')
+    if [ "$typ" = "deps" ]
+    then
+        rev=$(cat $out/DEPS | grep "\"${name}_rev\":" | sed 's/[^:]\+: //;s/"//g;s/,//')
+    else
+        rev=$(cat $out/pnacl/COMPONENT_REVISIONS | grep "$name=" | sed 's/[^=]\+=//')
+    fi
+
+    prefetch $name $url $rev ""
+done
+echo "  };"
+
+echo "  copySources = ''"
+echo "    cp -prd \${sources.native_client} native_client"
+echo "    chmod +wx native_client/toolchain_build"
+echo "    mkdir native_client/toolchain_build/src"
+echo
+
+tail -n +2 repos | while read line
+do
+    typ=$(echo $line | awk '{ print $2 }')
+    name=$(echo $line | awk '{ print $3 }')
+    dir=$(echo $line | awk '{ print $4 }')
+    if [ "$typ" = "deps" ]
+    then
+        echo "    ln -s \${sources.$name} $name"
+    else
+        echo "    cp -prd \${sources.$name} native_client/toolchain_build/src/$dir"
+    fi
+done
+
+echo
+echo "    chmod -R u+w native_client"
+echo "    patchShebangs native_client"
+echo
+echo "    native_client/src/trusted/service_runtime/export_header.py \\"
+echo "        native_client/src/trusted/service_runtime/include \\"
+echo "        native_client/toolchain_build/src/pnacl-newlib/newlib/libc/sys/nacl"
+echo
+echo "    cp native_client/src/untrusted/pthread/pthread.h native_client/toolchain_build/src/pnacl-newlib/newlib/libc/include/"
+echo "    cp native_client/src/untrusted/pthread/semaphore.h native_client/toolchain_build/src/pnacl-newlib/newlib/libc/include/"
+echo "  '';"
+echo "}"
diff --git a/pkgs/applications/networking/browsers/chromium/patches/remove_libgcc_eh.patch b/pkgs/applications/networking/browsers/chromium/patches/remove_libgcc_eh.patch
new file mode 100644
index 000000000000..1e56eed9480e
--- /dev/null
+++ b/pkgs/applications/networking/browsers/chromium/patches/remove_libgcc_eh.patch
@@ -0,0 +1,10 @@
+--- old/native_client/build/untrusted.gypi	2016-07-30 15:46:50.491990752 +0200
++++ new/native_client/build/untrusted.gypi	2016-07-30 15:46:57.740069142 +0200
+@@ -1538,7 +1538,6 @@
+         '-lc',
+         '-lnacl',
+         '-lgcc',
+-        '-lgcc_eh',
+         '-Wl,--end-group'
+       ],
+     },
diff --git a/pkgs/applications/networking/browsers/chromium/patches/translator_permission.patch b/pkgs/applications/networking/browsers/chromium/patches/translator_permission.patch
new file mode 100644
index 000000000000..edfc8a499f53
--- /dev/null
+++ b/pkgs/applications/networking/browsers/chromium/patches/translator_permission.patch
@@ -0,0 +1,20 @@
+--- a/ppapi/native_client/src/untrusted/pnacl_support_extension/pnacl_component_crx_gen.py	2016-06-12 13:12:11.263974789 +0200
++++ b/ppapi/native_client/src/untrusted/pnacl_support_extension/pnacl_component_crx_gen.py	2016-06-12 13:12:27.216043175 +0200
+@@ -229,7 +229,7 @@
+       assert (f == os.path.basename(f))
+       full_name = J(root, f)
+       target_name = UseWhitelistedChars(f, arch)
+-      shutil.copy(full_name, J(dest_dir, target_name))
++      shutil.copyfile(full_name, J(dest_dir, target_name))
+ 
+ 
+ def BuildArchForInstaller(version_quad, arch, lib_overrides):
+@@ -253,7 +253,7 @@
+   if arch in lib_overrides:
+     for (override_lib, desired_name) in lib_overrides[arch]:
+       target_name = UseWhitelistedChars(desired_name, arch)
+-      shutil.copy(override_lib, J(target_dir, target_name))
++      shutil.copyfile(override_lib, J(target_dir, target_name))
+ 
+ 
+ def BuildInstallerStyle(version_quad, lib_overrides, arches):
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b3cf49faf02e..3d7bb338ddd5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12469,6 +12469,7 @@ in
     pulseSupport = config.pulseaudio or true;
     enablePepperFlash = config.chromium.enablePepperFlash or false;
     enableWideVine = config.chromium.enableWideVine or false;
+    enableNaCl = config.chromium.enableNaCl or false;
     hiDPISupport = config.chromium.hiDPISupport or false;
   };
 
