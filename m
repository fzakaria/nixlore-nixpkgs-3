From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] osquery: build with the LLVM toolchain from nixpkgs
Date: Mon, 28 Dec 2026 13:44:13 +0000
Message-ID: <608495.patch.657ad3c56a79@nixpkgs.nixlore.dev>
In-Reply-To: <608495@nixpkgs.nixlore.dev>
References: <608495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608495/commits/657ad3c56a793b838d4ce10eb461a7f7c72c1806
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This replaces the binary toolchain. The goal is to
avoid the dependency on an opaque toolchain which is
not great from a supply chain point of view.

The BPF tables have been disabled. They rely on ebpfpub
that does not support recent LLVM versions.
These tables are deprecated upstream.
The tables were present but always empty unless a special flag
--enable_bpf_events was activated.

The NixOS test also executes on Linux aarch64 now.
---
 doc/release-notes/rl-2705.section.md          |   6 +
 nixos/tests/all-tests.nix                     |   2 +-
 nixos/tests/osquery.nix                       | 110 +++++++++---------
 .../os/osquery/fix-bundled-libraries.patch    |  57 +++++++++
 pkgs/by-name/os/osquery/package.nix           |  82 +++++++------
 pkgs/by-name/os/osquery/toolchain-bin.nix     |  53 ---------
 6 files changed, 166 insertions(+), 144 deletions(-)
 create mode 100644 pkgs/by-name/os/osquery/fix-bundled-libraries.patch
 delete mode 100644 pkgs/by-name/os/osquery/toolchain-bin.nix

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 8e02800ced64..16116089cd04 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -42,6 +42,12 @@
   The `i7` command no longer exists upstream; use `inform7` to compile projects and `inblorb` to package releases.
   See the [upstream release notes](https://github.com/ganelson/inform/releases/tag/v10.1.2).
 
+- `osquery` is now built with the LLVM toolchain from Nixpkgs instead of the binary toolchain provided by upstream.
+  The `bpf_process_events`, `bpf_socket_events` and `bpf_process_events_v2` tables are no longer available, as the library they rely on does not support recent LLVM versions.
+  These tables only returned data when enabled with the `enable_bpf_events` or `experiment_list` flags.
+  Upstream has deprecated them and plans to remove them in osquery 6.0.0. The audit-based `process_events` and `socket_events` tables can be used instead.
+  The related flags, such as `enable_bpf_events`, are gone too and osquery refuses to start when they are set.
+
 - `rauthy` has been updated from 0.37 to 0.38, which contains breaking changes. See the [upstream changelog](https://github.com/sebadob/rauthy/releases/tag/v0.38.0) for more details.
 
 - `rea` has been updated from 7.1.0 to 7.2.0. The `--filter-output` option now requires decimal slice bounds, and several tools return different result schemas. See the [upstream release notes](https://github.com/morluto/rea/releases/tag/rea-agents-7.2.0) for migration details.
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index c0a66aec395a..c569d7f7d6e5 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1440,7 +1440,7 @@ in
   orbit = runTestOn [ "x86_64-linux" ] ./orbit.nix;
   orthanc = runTest ./orthanc.nix;
   os-prober = handleTestOn [ "x86_64-linux" ] ./os-prober.nix { };
-  osquery = handleTestOn [ "x86_64-linux" ] ./osquery.nix { };
+  osquery = runTest ./osquery.nix;
   osrm-backend = runTest ./osrm-backend.nix;
   outline = runTest ./outline.nix;
   overlayfs = runTest ./overlayfs.nix;
diff --git a/nixos/tests/osquery.nix b/nixos/tests/osquery.nix
index e0ac28e68e90..e47b35ee355c 100644
--- a/nixos/tests/osquery.nix
+++ b/nixos/tests/osquery.nix
@@ -1,58 +1,56 @@
-import ./make-test-python.nix (
-  { lib, ... }:
-
-  let
-    config_refresh = "10";
-    nullvalue = "NULL";
-    utc = false;
-  in
-  {
-    name = "osquery";
-    meta.maintainers = with lib.maintainers; [
-      znewman01
-      lewo
-    ];
-
-    nodes.machine = _: {
-      services.osquery = {
-        enable = true;
-
-        settings.options = { inherit nullvalue utc; };
-        flags = {
-          inherit config_refresh;
-          nullvalue = "IGNORED";
-        };
+{ lib, ... }:
+
+let
+  config_refresh = "10";
+  nullvalue = "NULL";
+  utc = false;
+in
+{
+  name = "osquery";
+  meta.maintainers = with lib.maintainers; [
+    znewman01
+    lewo
+  ];
+
+  nodes.machine = _: {
+    services.osquery = {
+      enable = true;
+
+      settings.options = { inherit nullvalue utc; };
+      flags = {
+        inherit config_refresh;
+        nullvalue = "IGNORED";
       };
     };
-
-    testScript =
-      { nodes, ... }:
-      let
-        cfg = nodes.machine.services.osquery;
-      in
-      ''
-        machine.start()
-        machine.wait_for_unit("osqueryd.service")
-
-        # Stop the osqueryd service so that we can use osqueryi to check information stored in the database.
-        machine.wait_until_succeeds("systemctl stop osqueryd.service")
-
-        # osqueryd was able to query information about the host.
-        machine.succeed("echo 'SELECT address FROM etc_hosts LIMIT 1;' | osqueryi | tee /dev/console | grep -q '127.0.0.1'")
-
-        # osquery binaries respect configuration from the Nix config option.
-        machine.succeed("echo 'SELECT value FROM osquery_flags WHERE name = \"utc\";' | osqueryi | tee /dev/console | grep -q ${lib.boolToString utc}")
-
-        # osquery binaries respect configuration from the Nix flags option.
-        machine.succeed("echo 'SELECT value FROM osquery_flags WHERE name = \"config_refresh\";' | osqueryi | tee /dev/console | grep -q ${config_refresh}")
-
-        # Demonstrate that osquery binaries prefer configuration plugin options over CLI flags.
-        # https://osquery.readthedocs.io/en/latest/deployment/configuration/#options.
-        machine.succeed("echo 'SELECT value FROM osquery_flags WHERE name = \"nullvalue\";' | osqueryi | tee /dev/console | grep -q ${nullvalue}")
-
-        # Module creates directories for default database_path and pidfile flag values.
-        machine.succeed("test -d $(dirname ${cfg.flags.database_path})")
-        machine.succeed("test -d $(dirname ${cfg.flags.pidfile})")
-      '';
-  }
-)
+  };
+
+  testScript =
+    { nodes, ... }:
+    let
+      cfg = nodes.machine.services.osquery;
+    in
+    ''
+      machine.start()
+      machine.wait_for_unit("osqueryd.service")
+
+      # Stop the osqueryd service so that we can use osqueryi to check information stored in the database.
+      machine.wait_until_succeeds("systemctl stop osqueryd.service")
+
+      # osqueryd was able to query information about the host.
+      machine.succeed("echo 'SELECT address FROM etc_hosts LIMIT 1;' | osqueryi | tee /dev/console | grep -q '127.0.0.1'")
+
+      # osquery binaries respect configuration from the Nix config option.
+      machine.succeed("echo 'SELECT value FROM osquery_flags WHERE name = \"utc\";' | osqueryi | tee /dev/console | grep -q ${lib.boolToString utc}")
+
+      # osquery binaries respect configuration from the Nix flags option.
+      machine.succeed("echo 'SELECT value FROM osquery_flags WHERE name = \"config_refresh\";' | osqueryi | tee /dev/console | grep -q ${config_refresh}")
+
+      # Demonstrate that osquery binaries prefer configuration plugin options over CLI flags.
+      # https://osquery.readthedocs.io/en/latest/deployment/configuration/#options.
+      machine.succeed("echo 'SELECT value FROM osquery_flags WHERE name = \"nullvalue\";' | osqueryi | tee /dev/console | grep -q ${nullvalue}")
+
+      # Module creates directories for default database_path and pidfile flag values.
+      machine.succeed("test -d $(dirname ${cfg.flags.database_path})")
+      machine.succeed("test -d $(dirname ${cfg.flags.pidfile})")
+    '';
+}
diff --git a/pkgs/by-name/os/osquery/fix-bundled-libraries.patch b/pkgs/by-name/os/osquery/fix-bundled-libraries.patch
new file mode 100644
index 000000000000..4bdc883ccc94
--- /dev/null
+++ b/pkgs/by-name/os/osquery/fix-bundled-libraries.patch
@@ -0,0 +1,57 @@
+Fix the build of the bundled libraries with recent versions of Clang, libc++ and the Linux headers
+
+--- a/libraries/cmake/source/libaudit/src/lib/libaudit.h
++++ b/libraries/cmake/source/libaudit/src/lib/libaudit.h
+@@ -260,7 +260,9 @@
+ #define AUDIT_KEY_SEPARATOR 0x01
+ 
+ /* These are used in filter control */
++#ifndef AUDIT_FILTER_EXCLUDE
+ #define AUDIT_FILTER_EXCLUDE	AUDIT_FILTER_TYPE
++#endif
+ #define AUDIT_FILTER_MASK	0x07	/* Mask to get actual filter */
+ #define AUDIT_FILTER_UNSET	0x80	/* This value means filter is unset */
+ 
+--- a/libraries/cmake/source/rocksdb/src/third-party/folly/folly/synchronization/detail/ProxyLockable-inl.h
++++ b/libraries/cmake/source/rocksdb/src/third-party/folly/folly/synchronization/detail/ProxyLockable-inl.h
+@@ -13,6 +13,7 @@
+ #include <memory>
+ #include <mutex>
+ #include <stdexcept>
++#include <system_error>
+ #include <utility>
+ 
+ namespace folly {
+--- a/libraries/cmake/source/rocksdb/src/third-party/folly/folly/synchronization/DistributedMutex-inl.h
++++ b/libraries/cmake/source/rocksdb/src/third-party/folly/folly/synchronization/DistributedMutex-inl.h
+@@ -23,6 +23,7 @@
+ #include <atomic>
+ #include <cstddef>
+ #include <cstdint>
++#include <exception>
+ #include <limits>
+ #include <stdexcept>
+ #include <thread>
+--- a/libraries/cmake/source/sleuthkit/src/tsk/auto/db_sqlite.cpp
++++ b/libraries/cmake/source/sleuthkit/src/tsk/auto/db_sqlite.cpp
+@@ -17,6 +17,7 @@
+ #include "guid.h"
+ #include "../img/pool.hpp"
+ #include <string.h>
++#include <ctime>
+ #include <sstream>
+ #include <algorithm>
+ #include <unordered_set>
+--- a/libraries/cmake/source/sleuthkit/CMakeLists.txt
++++ b/libraries/cmake/source/sleuthkit/CMakeLists.txt
+@@ -172,6 +172,10 @@ function(sleuthkitMain)
+ 
+     PUBLIC
+       thirdparty_sleuthkit_base
++      # raw.c calls into tsk/util/file_system_utils.c. The util library
++      # links this one, so link it back: a build that resolves img after
++      # util otherwise fails with an undefined reference.
++      thirdparty_sleuthkit_util
+   )
+ 
+   # util library
diff --git a/pkgs/by-name/os/osquery/package.nix b/pkgs/by-name/os/osquery/package.nix
index 80164fc7210c..2204ce2f0201 100644
--- a/pkgs/by-name/os/osquery/package.nix
+++ b/pkgs/by-name/os/osquery/package.nix
@@ -3,18 +3,14 @@
   cacert,
   cmake,
   fetchFromGitHub,
-  fetchzip,
+  fetchpatch,
   fetchurl,
   git,
   perl,
   python3,
-  stdenv,
-  stdenvNoCC,
+  libcxxStdenv,
   ninja,
   nix-prefetch-git,
-  autoPatchelfHook,
-  jq,
-  removeReferencesTo,
   nixosTests,
   writers,
 }:
@@ -25,18 +21,9 @@ let
 
   opensslSrc = fetchurl info.openssl;
 
-  toolchain = import ./toolchain-bin.nix {
-    inherit
-      stdenv
-      lib
-      fetchzip
-      autoPatchelfHook
-      ;
-  };
-
 in
 
-stdenvNoCC.mkDerivation rec {
+libcxxStdenv.mkDerivation rec {
 
   pname = "osquery";
 
@@ -46,6 +33,36 @@ stdenvNoCC.mkDerivation rec {
 
   patches = [
     ./Remove-git-reset.patch
+    # Fixes for the bundled libraries without a merged upstream patch that applies:
+    # - libaudit: https://github.com/linux-audit/audit-userspace/commit/6b99375dc1a4fd0f337a82ec1707e75fcf369824
+    #   does not apply to the bundled version
+    # - sleuthkit: missing include, and link order issue from https://github.com/osquery/osquery/pull/9424 (not merged)
+    # - RocksDB: missing includes
+    ./fix-bundled-libraries.patch
+    # <sys/sysctl.h> has been removed from glibc 2.32
+    # https://github.com/osquery/osquery/pull/9423
+    (fetchpatch {
+      url = "https://github.com/osquery/osquery/commit/51fb9d5e2b3c977c59a5bd2fee4968390b80d027.patch";
+      includes = [
+        "osquery/tables/system/linux/*"
+        "osquery/tables/system/posix/*"
+      ];
+      hash = "sha256-znSgS1PNwbWi7dwszcgu6BJ4peRiJJ5xnhjqAnojTAs=";
+    })
+    # std::aligned_storage is used without including <type_traits> in the bundled aws-crt-cpp
+    (fetchpatch {
+      url = "https://github.com/awslabs/aws-crt-cpp/commit/f9ad934c7e3863f49245cd326e9f7f60ab306be2.patch";
+      stripLen = 1;
+      extraPrefix = "libraries/cmake/source/aws-sdk-cpp/src/aws-crt-cpp/";
+      hash = "sha256-cGMOwfXEekexUxOeeKahuwg+L07tSnp5kZ4Up/igMk4=";
+    })
+    # Ill-formed constant expression in the bundled Boost, rejected since Clang 16
+    (fetchpatch {
+      url = "https://github.com/boostorg/numeric_conversion/commit/50a1eae942effb0a9b90724323ef8f2a67e7984a.patch";
+      relative = "include";
+      extraPrefix = "libraries/cmake/source/boost/src/libs/numeric/conversion/include/";
+      hash = "sha256-TuJS8y/Zapno16K8KLA1775gIsy+Kl+t9u7cb+TdC98=";
+    })
   ];
 
   nativeBuildInputs = [
@@ -54,40 +71,37 @@ stdenvNoCC.mkDerivation rec {
     perl
     python3
     ninja
-    autoPatchelfHook
-    jq
-    removeReferencesTo
   ];
 
   postPatch = ''
     substituteInPlace cmake/install_directives.cmake --replace "/control" "control"
     substituteInPlace osquery/utils/config/default_paths.h \
       --replace-fail '"/opt/osquery/share/osquery/certs/"' "\"$out/share/osquery/certs/\""
+    # - OpenSSL embeds the value of CC, do not give it the full path of the compiler
+    # - libunwind is only provided by the upstream toolchain
+    substituteInPlace libraries/cmake/formula/openssl/CMakeLists.txt \
+      --replace-fail '"CC=''${CMAKE_C_COMPILER}"' "\"CC=$CC\"" \
+      --replace-fail '-lunwind' ""
   '';
 
-  configurePhase = ''
-    mkdir build
-    cd build
-    cmake .. \
-      -DCMAKE_INSTALL_PREFIX=$out \
-      -DOSQUERY_TOOLCHAIN_SYSROOT=${toolchain} \
-      -DOSQUERY_VERSION=${version} \
-      -DCMAKE_PREFIX_PATH=${toolchain}/usr/lib/cmake \
-      -DCMAKE_LIBRARY_PATH=${toolchain}/usr/lib \
-      -DOSQUERY_OPENSSL_ARCHIVE_PATH=${opensslSrc} \
-      -GNinja
-  '';
+  cmakeFlags = [
+    (lib.cmakeFeature "OSQUERY_VERSION" version)
+    (lib.cmakeFeature "OSQUERY_OPENSSL_ARCHIVE_PATH" "${opensslSrc}")
+    # ebpfpub and the linuxevents experiment do not support recent LLVM versions
+    # https://github.com/osquery/osquery/issues/8691
+    (lib.cmakeBool "OSQUERY_BUILD_BPF" false)
+    (lib.cmakeBool "OSQUERY_BUILD_EXPERIMENTS" false)
+  ];
 
-  disallowedReferences = [ toolchain ];
+  disallowedReferences = [ libcxxStdenv.cc ];
 
   postInstall = ''
     rm -rf $out/control
     ln -sf ${cacert}/etc/ssl/certs/ca-bundle.crt $out/share/osquery/certs/certs.pem
-    remove-references-to -t ${toolchain} $out/bin/osqueryd
   '';
 
   passthru = {
-    inherit opensslSrc toolchain;
+    inherit opensslSrc;
     tests = {
       inherit (nixosTests) osquery;
     };
diff --git a/pkgs/by-name/os/osquery/toolchain-bin.nix b/pkgs/by-name/os/osquery/toolchain-bin.nix
deleted file mode 100644
index 1a22c72a3db1..000000000000
--- a/pkgs/by-name/os/osquery/toolchain-bin.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchzip,
-  autoPatchelfHook,
-}:
-let
-
-  version = "1.1.0";
-
-  dist = {
-    "x86_64-linux" = {
-      url = "https://github.com/osquery/osquery-toolchain/releases/download/${version}/osquery-toolchain-${version}-x86_64.tar.xz";
-      hash = "sha256-irekR8a0d+T64+ZObgblsLoc4kVBmb6Gv0Qf8dLDCMk=";
-    };
-    "aarch64-linux" = {
-      url = "https://github.com/osquery/osquery-toolchain/releases/download/${version}/osquery-toolchain-${version}-aarch64.tar.xz";
-      hash = "sha256-cQlx9AtO6ggIQqHowa+42wQ4YCMCN4Gb+0qqVl2JElw=";
-    };
-  };
-
-in
-
-stdenv.mkDerivation {
-
-  name = "osquery-toolchain-bin";
-
-  inherit version;
-
-  src = fetchzip dist.${stdenv.hostPlatform.system};
-
-  nativeBuildInputs = [ autoPatchelfHook ];
-
-  installPhase = ''
-    mkdir $out
-    cp -r * $out
-  '';
-
-  meta = {
-    description = "LLVM-based toolchain for Linux designed to build a portable osquery";
-    homepage = "https://github.com/osquery/osquery-toolchain";
-    platforms = [
-      "x86_64-linux"
-      "aarch64-linux"
-    ];
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = with lib.licenses; [
-      gpl2Only
-      asl20
-    ];
-    maintainers = [ ];
-  };
-}
