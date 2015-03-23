From: "Jordan Woehr" <jordanwoehr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Add ct-ng package.
Date: Mon, 23 Mar 2015 17:43:38 +0000
Message-ID: <6952.patch.9454154e3405@nixpkgs.nixlore.dev>
In-Reply-To: <6952@nixpkgs.nixlore.dev>
References: <6952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6952/commits/9454154e34054eb233157dc007950837ea81e88d
X-GitHub-Login: woehr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed test condition and escaping for standalone execution.
---
 .../tools/crosstool-ng/ct-ng.patch            | 12 +++
 .../tools/crosstool-ng/default.nix            | 90 +++++++++++++++++++
 .../crosstool-ng/patch-toolchain-sources.sh   | 29 ++++++
 pkgs/top-level/all-packages.nix               |  2 +
 4 files changed, 133 insertions(+)
 create mode 100644 pkgs/development/tools/crosstool-ng/ct-ng.patch
 create mode 100644 pkgs/development/tools/crosstool-ng/default.nix
 create mode 100644 pkgs/development/tools/crosstool-ng/patch-toolchain-sources.sh

diff --git a/pkgs/development/tools/crosstool-ng/ct-ng.patch b/pkgs/development/tools/crosstool-ng/ct-ng.patch
new file mode 100644
index 000000000000..74e92bcae6d9
--- /dev/null
+++ b/pkgs/development/tools/crosstool-ng/ct-ng.patch
@@ -0,0 +1,12 @@
+diff --git a/scripts/crosstool-NG.sh.in b/scripts/crosstool-NG.sh.in
+index 53ac552..d5904f7 100644
+--- a/scripts/crosstool-NG.sh.in
++++ b/scripts/crosstool-NG.sh.in
+@@ -609,6 +609,7 @@ if [ -z "${CT_RESTART}" ]; then
+         do_libc_extract
+         do_debug_extract
+         do_test_suite_extract
++        do_nix_patching
+         CT_EndStep
+     fi
+ fi
diff --git a/pkgs/development/tools/crosstool-ng/default.nix b/pkgs/development/tools/crosstool-ng/default.nix
new file mode 100644
index 000000000000..9218d890d2b0
--- /dev/null
+++ b/pkgs/development/tools/crosstool-ng/default.nix
@@ -0,0 +1,90 @@
+{ stdenv, lib, makeWrapper, fetchurl, writeScript
+, gcc, m4, perl, which, gperf, bison, flex, texinfo, wget, libtool, automake
+, ncurses, file, unzip, python, expat
+}:
+let
+  inherit (lib) concatMapStringsSep;
+  inherit (stdenv) mkDerivation ;
+  inherit (stdenv.lib) overrideDerivation;
+
+  version = "1.20.0";
+
+  gcc-wrapper-with-triple = mkDerivation rec {
+    name = "gcc-with-triple-fakey";
+    srcs = [];
+    builder = writeScript "${name}-builder.sh" ''
+      source $stdenv/setup
+      mkdir -p $out/bin
+      ln -s $NIX_CC/bin/gcc $out/bin/$(basename $(find ${gcc.cc.outPath}/bin -name \*-gcc))
+      ln -s $NIX_CC/bin/g++ $out/bin/$(basename $(find ${gcc.cc.outPath}/bin -name \*-g++))
+    '';
+  };
+
+  # We override expat to provide static libs as well since the ct-ng config
+  # might want static libs
+  expat-static = overrideDerivation expat (origAttrs: {
+    dontDisableStatic = true;
+  });
+
+in mkDerivation rec {
+  name = "crosstool-ng-${version}";
+
+  src = fetchurl {
+    url = "http://crosstool-ng.org/download/crosstool-ng/${name}.tar.bz2";
+    sha256 = "0r1lqwqgw90q3a3gpr1a29zvn84r5d9id17byrid5nxmld8x5cdz";
+  };
+
+  buildInputs = [ makeWrapper ];
+
+  # This patch adds a call to the script patchToolchainSourcesScript
+  # after ct-ng does its own patching.
+  patches = [ ./ct-ng.patch ];
+
+  # This script is executed by ct-ng after it does its own patching.
+  # It fixes some absolute pathes (/bin/pwd) in toolchain sources
+  patchToolchainSourcesScript = ./patch-toolchain-sources.sh;
+
+  # Clearing CC was required otherwise the target compiler was misidentified
+  # when building the ncurses (dependency of native gdb)
+  # CXX cleared simply because CC was also cleared, although clearing it may
+  # not be required
+  postInstall = ''
+    # We use substituteInPlace in patchToolchainSourcesScript so add it to ct-ng
+    declare -f substitute >> $out/lib/ct-ng.${version}/scripts/functions
+    declare -f substituteInPlace >> $out/lib/ct-ng.${version}/scripts/functions
+
+    # ct-ng.patch adds a call to the function defined in patchToolchainSourcesScript
+    cat $patchToolchainSourcesScript >> $out/lib/ct-ng.${version}/scripts/functions
+
+    # ct-ng requires all its inputs be discoverable for building (just adding to
+    # PATH is insufficient) so we make use of stdenv's setup, but only if run
+    # standalone. We use whether NIX_BUILD_TOP is set or not to determine this.
+    wrapProgram $out/bin/ct-ng \
+      --set LD_LIBRARY_PATH "" \
+      --run "if [ -z \"\$NIX_BUILD_TOP\" ]; then \
+                NIX_BUILD_TOP=\$(pwd); \
+                propagatedNativeBuildInputs=\"\$(cat $out/nix-support/propagated-native-build-inputs)\"; \
+                source $stdenv/setup; \
+             fi" \
+      --prefix PATH : ${gcc-wrapper-with-triple}/bin \
+      --set CC "" \
+      --set CXX ""
+  '';
+
+  # These are inputs that are both required to install ct-ng and required to
+  # build common components of toolchains (e.g. gcc and m4 are required to build
+  # gmp when ct-ng is run standalone but are not required for installing ct-ng).
+  # None (few?) of these dependencies are discovered by nix since ct-ng is, for
+  # the most part, just a collection of shell scripts. The assumption is that
+  # anything invoking, or depending on, ct-ng will require all of these
+  # dependencies. All propagated build inputs also wrap the ct-ng script so it
+  # can be run standalone, meaning any additional build dependencies for
+  # toolchain components should also be added.
+  propagatedBuildInputs = [
+    # To build/run ct-ng
+    which gperf bison flex texinfo wget libtool automake ncurses file unzip
+    gcc m4   # For building gmp
+    perl     # For installing linux headers
+    python expat-static # For gdb
+  ];
+}
diff --git a/pkgs/development/tools/crosstool-ng/patch-toolchain-sources.sh b/pkgs/development/tools/crosstool-ng/patch-toolchain-sources.sh
new file mode 100644
index 000000000000..841c8b3b3796
--- /dev/null
+++ b/pkgs/development/tools/crosstool-ng/patch-toolchain-sources.sh
@@ -0,0 +1,29 @@
+# The following is a check that patches don't get applied multiple times in the
+# same manner that ct-ng does.
+
+do_nix_patching() {
+    # Check if already patched
+    if [ -e "${CT_SRC_DIR}/.nix-patches.patched" ]; then
+        CT_DoLog DEBUG "Already applied nix patching."
+        return 0
+    fi
+
+    # Check if previously partially patched
+    if [ -e "${CT_SRC_DIR}/.nix-patches.patching" ]; then
+        CT_DoLog ERROR "Nix patches were partially applied."
+        CT_DoLog ERROR "Please remove first:"
+        CT_DoLog ERROR " - All source directories and .extracted files."
+        CT_DoLog ERROR " - the .nix-patches.patching file'"
+        CT_Abort "I'll stop now to avoid any carnage..."
+    fi
+    CT_DoExecLog DEBUG touch "${CT_SRC_DIR}/.nix-patches.patching"
+
+    #Now we do the patching
+    CT_DoLog EXTRA "Extra Nix patching"
+    for f in $(find ${CT_WORK_DIR}/src -type f -name configure -o -name Makefile); do
+        substituteInPlace $f --replace /bin/pwd pwd
+    done
+
+    CT_DoExecLog DEBUG touch "${CT_SRC_DIR}/.nix-patches.patched"
+    CT_DoExecLog DEBUG rm -f "${CT_SRC_DIR}/.nix-patches.patching"
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e5b322fc6feb..1ba655bcc152 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1029,6 +1029,8 @@ let
 
   cron = callPackage ../tools/system/cron { };
 
+  crosstool-ng = callPackage ../development/tools/crosstool-ng/default.nix { };
+
   cudatoolkit5 = callPackage ../development/compilers/cudatoolkit/5.5.nix {
     python = python26;
   };
