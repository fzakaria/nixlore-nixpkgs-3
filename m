From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netdata: 2.12.3 -> 2.13.1
Date: Thu, 19 Nov 2026 20:08:09 +0000
Message-ID: <590575.patch.a04764f0bf2d@nixpkgs.nixlore.dev>
In-Reply-To: <590575@nixpkgs.nixlore.dev>
References: <590575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590575/commits/a04764f0bf2dc0a7693912444afbe1cb3b7a9a35
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/netdata.nix | 14 +++-
 .../system/netdata/dashboard-v3-add.patch     | 29 ++++---
 pkgs/tools/system/netdata/default.nix         | 75 +++++++++++--------
 .../system/netdata/use-local-corrosion.patch  | 13 ++--
 .../netdata/use-local-libbacktrace.patch      | 12 +--
 .../system/netdata/use-local-sqlite.patch     | 26 -------
 pkgs/top-level/all-packages.nix               |  5 +-
 7 files changed, 84 insertions(+), 90 deletions(-)
 delete mode 100644 pkgs/tools/system/netdata/use-local-sqlite.patch

diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
index 25d7db8fd15d..2477637df81e 100644
--- a/nixos/modules/services/monitoring/netdata.nix
+++ b/nixos/modules/services/monitoring/netdata.nix
@@ -14,6 +14,7 @@ let
     ln -s /run/wrappers/bin/debugfs.plugin $out/libexec/netdata/plugins.d/debugfs.plugin
     ln -s /run/wrappers/bin/freeipmi.plugin $out/libexec/netdata/plugins.d/freeipmi.plugin
     ln -s /run/wrappers/bin/go.d.plugin $out/libexec/netdata/plugins.d/go.d.plugin
+    ln -s /run/wrappers/bin/ipmi.plugin $out/libexec/netdata/plugins.d/ipmi.plugin
     ln -s /run/wrappers/bin/logs-management.plugin $out/libexec/netdata/plugins.d/logs-management.plugin
     ln -s /run/wrappers/bin/network-viewer.plugin $out/libexec/netdata/plugins.d/network-viewer.plugin
     ln -s /run/wrappers/bin/otel-plugin $out/libexec/netdata/plugins.d/otel-plugin
@@ -371,7 +372,7 @@ in
         AmbientCapabilities = lib.optional isThereAnyWireGuardTunnels "CAP_NET_ADMIN";
         # Capabilities
         CapabilityBoundingSet = [
-          "CAP_DAC_OVERRIDE" # is required for freeipmi and slabinfo plugins
+          "CAP_DAC_OVERRIDE" # is required for freeipmi, ipmi and slabinfo plugins
           "CAP_DAC_READ_SEARCH" # is required for apps, systemd-journal and go.d/filecheck collector
           "CAP_NET_ADMIN" # is required for the go.d/wireguard collector
           "CAP_NET_BIND_SERVICE" # is required for the go.d/snmp_traps collector
@@ -385,7 +386,7 @@ in
           "CAP_SYS_PTRACE" # is required for apps plugin
           "CAP_SYS_RESOURCE" # is required for ebpf plugin
         ]
-        ++ lib.optionals cfg.package.withIpmi [
+        ++ lib.optionals cfg.package.withFreeIpmi [
           "CAP_FOWNER"
           "CAP_SYS_RAWIO"
         ]
@@ -479,6 +480,15 @@ in
       };
     }
     // lib.optionalAttrs (cfg.package.withIpmi) {
+      "ipmi.plugin" = {
+        source = "${cfg.package}/libexec/netdata/plugins.d/ipmi.plugin.org";
+        capabilities = "cap_dac_override+ep";
+        owner = cfg.user;
+        group = cfg.group;
+        permissions = "u+rx,g+x,o-rwx";
+      };
+    }
+    // lib.optionalAttrs (cfg.package.withFreeIpmi) {
       "freeipmi.plugin" = {
         source = "${cfg.package}/libexec/netdata/plugins.d/freeipmi.plugin.org";
         capabilities = "cap_dac_override,cap_fowner,cap_sys_rawio+ep";
diff --git a/pkgs/tools/system/netdata/dashboard-v3-add.patch b/pkgs/tools/system/netdata/dashboard-v3-add.patch
index 2a80da941cdd..88f2323aef09 100644
--- a/pkgs/tools/system/netdata/dashboard-v3-add.patch
+++ b/pkgs/tools/system/netdata/dashboard-v3-add.patch
@@ -1,29 +1,23 @@
 diff --git a/packaging/cmake/Modules/NetdataDashboard.cmake b/packaging/cmake/Modules/NetdataDashboard.cmake
-index 098eaffcf..9f827d840 100644
 --- a/packaging/cmake/Modules/NetdataDashboard.cmake
 +++ b/packaging/cmake/Modules/NetdataDashboard.cmake
-@@ -21,37 +21,11 @@ endfunction()
- # This is unfortunately complicated due to how we need to handle the
- # generation of the CMakeLists file for the dashboard code.
+@@ -27,35 +27,12 @@
+ # Bundle the dashboard code for inclusion during install.
  function(bundle_dashboard)
--  include(ExternalProject)
--
    set(dashboard_src_dir "${CMAKE_BINARY_DIR}/dashboard-src")
 -  set(dashboard_src_prefix "${dashboard_src_dir}/dist/agent")
 +  set(dashboard_src_prefix "${dashboard_src_dir}/agent")
-   set(dashboard_bin_dir "${CMAKE_BINARY_DIR}/dashboard-bin")
--  set(DASHBOARD_URL "https://app.netdata.cloud/agent.tar.gz" CACHE STRING
--      "URL used to fetch the local agent dashboard code")
--
--  message(STATUS "Preparing local agent dashboard code")
--
+   set(cleanup_script "${NETDATA_DASHBOARD_CLEANUP_SCRIPT}")
+   message(STATUS "Preparing local agent dashboard code")
+ 
 -  message(STATUS "  Fetching ${DASHBOARD_URL}")
 -  file(DOWNLOAD
 -       "${DASHBOARD_URL}"
 -       "${CMAKE_BINARY_DIR}/dashboard.tar.gz"
 -       TIMEOUT 180
 -       STATUS fetch_status)
--
++  file(COPY "@dashboardPath@/" DESTINATION "${dashboard_src_dir}" NO_SOURCE_PERMISSIONS)
+ 
 -  list(GET fetch_status 0 result)
 -
 -  if(result)
@@ -31,14 +25,17 @@ index 098eaffcf..9f827d840 100644
 -  else()
 -    message(STATUS "  Fetching ${DASHBOARD_URL} -- Done")
 -  endif()
- 
+-
 -  message(STATUS "  Extracting dashboard code")
+-  # The extracted tree is both the install source and the reference for the
+-  # stale-file cleanup, so a reused build directory must not keep an older release.
+-  file(REMOVE_RECURSE "${dashboard_src_dir}")
 -  extract_gzipped_tarball(
 -    "${CMAKE_BINARY_DIR}/dashboard.tar.gz"
 -    "${dashboard_src_dir}"
 -  )
 -  message(STATUS "  Extracting dashboard code -- Done")
-+  file(COPY "@dashboardPath@/" DESTINATION "${dashboard_src_dir}" NO_SOURCE_PERMISSIONS)
- 
+-
    handle_braindead_versioning_insanity("${dashboard_src_prefix}")
  
+   # An archive in an unexpected layout would otherwise install an empty or
diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
index d616e84ae1c2..9898adecd8f2 100644
--- a/pkgs/tools/system/netdata/default.nix
+++ b/pkgs/tools/system/netdata/default.nix
@@ -1,4 +1,5 @@
 {
+  aws-lc,
   bash,
   bison,
   buildGoModule,
@@ -13,7 +14,6 @@
   flex,
   freeipmi,
   go,
-  jemalloc,
   json_c,
   lib,
   libbacktrace,
@@ -41,6 +41,7 @@
   stdenv,
   symlinkJoin,
   systemdLibs,
+  unzip,
   zlib,
 
   withCloudUi ? false,
@@ -48,7 +49,9 @@
   withCups ? false,
   withDBengine ? true,
   withDebug ? false,
+  withDem ? stdenv.hostPlatform.isLinux,
   withEbpf ? false,
+  withFreeIpmi ? stdenv.hostPlatform.isLinux,
   withIpmi ? stdenv.hostPlatform.isLinux,
   withLibbacktrace ? true,
   withML ? true,
@@ -66,13 +69,13 @@ stdenv.mkDerivation (
   finalAttrs:
   {
     pname = "netdata";
-    version = "2.12.3";
+    version = "2.13.1";
 
     src = fetchFromGitHub {
       owner = "netdata";
       repo = "netdata";
       rev = "v${finalAttrs.version}";
-      hash = "sha256-odSzIXCRJr1lePMSOyLfZ8qJZ/EI1j2RxZFbpM+9WR8=";
+      hash = "sha256-sxxZ69I1n1qhi7bF+nneuzmhl3STWUYtkUe4HgeHDis=";
       fetchSubmodules = true;
     };
 
@@ -86,6 +89,7 @@ stdenv.mkDerivation (
       makeWrapper
       ninja
       pkg-config
+      unzip
     ]
     ++ lib.optionals withCups [ cups.dev ]
     ++ lib.optionals (withNetflow || withOtel || withSystemdJournal) [
@@ -99,7 +103,6 @@ stdenv.mkDerivation (
     buildInputs = [
       bash
       curl
-      jemalloc
       json_c
       libuv
       libyaml
@@ -114,13 +117,14 @@ stdenv.mkDerivation (
       libcap
       libuuid
     ]
+    ++ lib.optionals (withNetflow || withOtel) [ aws-lc ]
     ++ lib.optionals withConnPrometheus [ snappy ]
     ++ lib.optionals withCups [ cups ]
     ++ lib.optionals withEbpf [
       libbpf
       libelf
     ]
-    ++ lib.optionals withIpmi [ freeipmi ]
+    ++ lib.optionals withFreeIpmi [ freeipmi ]
     ++ lib.optionals withLibbacktrace [ libbacktrace ]
     ++ lib.optionals withNetfilter [
       libmnl
@@ -139,16 +143,15 @@ stdenv.mkDerivation (
 
       ./use-local-corrosion.patch
       ./use-local-libbacktrace.patch
-      ./use-local-sqlite.patch
     ]
     ++ lib.optional withCloudUi (
       replaceVars ./dashboard-v3-add.patch {
         # FIXME web.archive.org link can be replace once https://github.com/netdata/netdata-cloud/issues/1081 resolved
-        # last update 11/09/2026 00:37:01
+        # last update 11/19/2026 17:52:50
         dashboardPath = fetchzip {
           # The `if_` suffix is intentional, with out it the hash will vary depending on the region
-          url = "https://web.archive.org/web/20261109003701if_/https://app.netdata.cloud/agent.tar.gz";
-          hash = "sha256-hA2ynyctynIJXyZFlcTtbm2sIVnMc87x+UMomMX0MvE=";
+          url = "https://web.archive.org/web/20261119175250if_/https://app.netdata.cloud/agent.tar.gz";
+          hash = "sha256-OoDPTK6/ypyqnrpDtAbjuhFwFe+Bo++co9hj+21qVgQ=";
         };
       }
     );
@@ -161,7 +164,9 @@ stdenv.mkDerivation (
     disallowedReferences = lib.optional (!withDebug) zlib.dev;
 
     dontStrip = withDebug || withLibbacktrace;
-    env.NIX_CFLAGS_COMPILE = lib.optionalString withDebug "-O1 -ggdb -DNETDATA_INTERNAL_CHECKS=1";
+    env.NIX_CFLAGS_COMPILE =
+      "-fno-semantic-interposition"
+      + lib.optionalString withDebug " -O1 -ggdb -DNETDATA_INTERNAL_CHECKS=1";
 
     postInstall = ''
       # Relocate one folder above.
@@ -188,6 +193,10 @@ stdenv.mkDerivation (
       mv $out/libexec/netdata/plugins.d/go.d.plugin \
         $out/libexec/netdata/plugins.d/godplugin
       ${lib.optionalString withIpmi ''
+        mv $out/libexec/netdata/plugins.d/ipmi.plugin \
+          $out/libexec/netdata/plugins.d/ipmi.plugin.org
+      ''}
+      ${lib.optionalString withFreeIpmi ''
         mv $out/libexec/netdata/plugins.d/freeipmi.plugin \
           $out/libexec/netdata/plugins.d/freeipmi.plugin.org
       ''}
@@ -231,23 +240,29 @@ stdenv.mkDerivation (
         export GOPATH=$TMPDIR/go
         export GOSUMDB=off
 
-        substituteInPlace packaging/cmake/Modules/NetdataGoTools.cmake \
+        substituteInPlace packaging/cmake/Modules/NetdataGoTools.cmake packaging/cmake/Modules/NetdataSystemFiles.cmake \
           --replace-fail 'GOPROXY=https://proxy.golang.org' 'GOPROXY=${LOCAL_GOPROXY}'
 
         # Prevent the path to be caught into the Nix store path.
-        substituteInPlace CMakeLists.txt \
-          --replace-fail 'GOPROXY=https://proxy.golang.org' 'GOPROXY=${LOCAL_GOPROXY}' \
-          --replace-fail 'set(CACHE_DIR "''${NETDATA_RUNTIME_PREFIX}/var/cache/netdata")' 'set(CACHE_DIR "/var/cache/netdata")' \
-          --replace-fail 'set(CONFIG_DIR "''${NETDATA_RUNTIME_PREFIX}/etc/netdata")' 'set(CONFIG_DIR "/etc/netdata")' \
-          --replace-fail 'set(LIBCONFIG_DIR "''${NETDATA_RUNTIME_PREFIX}/usr/lib/netdata/conf.d")' 'set(LIBCONFIG_DIR "${placeholder "out"}/share/netdata/conf.d")' \
-          --replace-fail 'set(LOG_DIR "''${NETDATA_RUNTIME_PREFIX}/var/log/netdata")' 'set(LOG_DIR "/var/log/netdata")' \
-          --replace-fail 'set(PLUGINS_DIR "''${NETDATA_RUNTIME_PREFIX}/usr/libexec/netdata/plugins.d")' 'set(PLUGINS_DIR "${placeholder "out"}/libexec/netdata/plugins.d")' \
+        substituteInPlace packaging/cmake/Modules/NetdataInstallLayout.cmake \
+          --replace-fail 'set(CACHE_DIR "''${NETDATA_RUNTIME_PREFIX}/''${CACHE_DEST}")' 'set(CACHE_DIR "/var/cache/netdata")' \
+          --replace-fail 'set(CONFIG_DIR "''${NETDATA_RUNTIME_PREFIX}/''${CONFIG_DEST}")' 'set(CONFIG_DIR "/etc/netdata")' \
+          --replace-fail 'set(LIBCONFIG_DIR "''${NETDATA_RUNTIME_PREFIX}/''${LIBCONFIG_DEST}")' 'set(LIBCONFIG_DIR "${placeholder "out"}/share/netdata/conf.d")' \
+          --replace-fail 'set(LOG_DIR "''${NETDATA_RUNTIME_PREFIX}/''${LOG_DEST}")' 'set(LOG_DIR "/var/log/netdata")' \
+          --replace-fail 'set(PLUGINS_DIR "''${NETDATA_RUNTIME_PREFIX}/''${PLUGINS_DEST}")' 'set(PLUGINS_DIR "${placeholder "out"}/libexec/netdata/plugins.d")' \
           --replace-fail 'set(STOCK_DATA_DIR "''${NETDATA_RUNTIME_PREFIX}/''${STOCK_DATA_DEST}")' 'set(STOCK_DATA_DIR "${placeholder "out"}/share/netdata")' \
-          --replace-fail 'set(VARLIB_DIR "''${NETDATA_RUNTIME_PREFIX}/var/lib/netdata")' 'set(VARLIB_DIR "/var/lib/netdata")' \
-          --replace-fail 'set(pkglibexecdir_POST "''${NETDATA_RUNTIME_PREFIX}/usr/libexec/netdata")' 'set(pkglibexecdir_POST "${placeholder "out"}/libexec/netdata")' \
+          --replace-fail 'set(VARLIB_DIR "''${NETDATA_RUNTIME_PREFIX}/''${VARLIB_DEST}")' 'set(VARLIB_DIR "/var/lib/netdata")'
+
+        substituteInPlace packaging/cmake/Modules/NetdataSystemFiles.cmake \
+          --replace-fail 'set(pkglibexecdir_POST "''${NETDATA_RUNTIME_PREFIX}/''${LIBEXEC_DEST}")' 'set(pkglibexecdir_POST "${placeholder "out"}/libexec/netdata")' \
           --replace-fail 'set(localstatedir_POST "''${NETDATA_RUNTIME_PREFIX}/var")' 'set(localstatedir_POST "/var")' \
-          --replace-fail 'set(BINDIR usr/sbin)' 'set(BINDIR "bin")' \
           --replace-fail 'set(BUILD_INFO_CMAKE_CACHE_ARCHIVE_PATH "usr/share/netdata")' 'set(BUILD_INFO_CMAKE_CACHE_ARCHIVE_PATH "${placeholder "out"}/share/netdata")'
+
+        substituteInPlace CMakeLists.txt \
+          --replace-fail 'set(BINDIR usr/sbin)' 'set(BINDIR "bin")'
+
+        unzip -q ${sqlite.src} -d $TMPDIR/sqlite
+        cmakeFlagsArray+=("-DNETDATA_SQLITE_SOURCE_DIR=$(echo $TMPDIR/sqlite/sqlite-src-*)")
       '';
 
     cmakeFlags = [
@@ -255,14 +270,15 @@ stdenv.mkDerivation (
       (lib.cmakeBool "ENABLE_DASHBOARD" withCloudUi)
       (lib.cmakeBool "ENABLE_DBENGINE" withDBengine)
       (lib.cmakeBool "ENABLE_EXPORTER_PROMETHEUS_REMOTE_WRITE" withConnPrometheus)
-      (lib.cmakeBool "ENABLE_JEMALLOC" true)
       (lib.cmakeBool "ENABLE_LIBBACKTRACE" withLibbacktrace)
       (lib.cmakeBool "ENABLE_ML" withML)
       (lib.cmakeBool "ENABLE_ND_MCP" withNdMcp)
       (lib.cmakeBool "ENABLE_NETDATA_JOURNAL_FILE_READER" withSystemdJournal)
       (lib.cmakeBool "ENABLE_PLUGIN_CUPS" withCups)
+      (lib.cmakeBool "ENABLE_PLUGIN_DEM" withDem)
       (lib.cmakeBool "ENABLE_PLUGIN_EBPF" withEbpf)
-      (lib.cmakeBool "ENABLE_PLUGIN_FREEIPMI" withIpmi)
+      (lib.cmakeBool "ENABLE_PLUGIN_FREEIPMI" withFreeIpmi)
+      (lib.cmakeBool "ENABLE_PLUGIN_IPMI" withIpmi)
       (lib.cmakeBool "ENABLE_PLUGIN_NETFLOW" withNetflow)
       (lib.cmakeBool "ENABLE_PLUGIN_NETWORK_VIEWER" withNetworkViewer)
       (lib.cmakeBool "ENABLE_PLUGIN_NFACCT" withNetfilter)
@@ -272,10 +288,8 @@ stdenv.mkDerivation (
       (lib.cmakeBool "ENABLE_PLUGIN_XENSTAT" false)
       # Suggested by upstream.
       "-G Ninja"
-
-      "-DNETDATA_SQLITE_SOURCE_PATH=${sqlite.src}"
     ]
-    ++ lib.optional withML "-DNETDATA_DLIB_SOURCE_PATH=${dlib.src}";
+    ++ lib.optional withML "-DNETDATA_DLIB_SOURCE_DIR=${dlib.src}";
 
     postFixup = ''
       wrapProgram $out/bin/netdata-claim.sh --prefix PATH : ${lib.makeBinPath [ openssl ]}
@@ -320,9 +334,9 @@ stdenv.mkDerivation (
           pname = "${finalAttrs.pname}-go-plugins";
           inherit (finalAttrs) version src;
 
-          sourceRoot = "${finalAttrs.src.name}/src/go/plugin/go.d";
+          sourceRoot = "${finalAttrs.src.name}/src/go";
 
-          vendorHash = "sha256-TnPESR5++21k6cUsBTmDkUj069/phwoLDvPI7fbgJR4=";
+          vendorHash = "sha256-amTRVfgIaifmayKsB9/DjPwVdVdie8keWDkEGTWG2II=";
           proxyVendor = true;
           doCheck = false;
 
@@ -340,6 +354,7 @@ stdenv.mkDerivation (
         }).goModules;
 
       inherit
+        withFreeIpmi
         withIpmi
         withNdsudo
         withNetworkViewer
@@ -375,13 +390,13 @@ stdenv.mkDerivation (
             src
             cargoRoot
             ;
-          hash = "sha256-eUsgb82KDB9T2UjAIUzp7+EGt8qZDI2kc5y/ykeT6ZA=";
+          hash = "sha256-eOXiMIpJ/GAeLMZ62zPbrfg0DeWc5Y6uNewy/ffEuS4=";
         })
         (rustPlatform.fetchCargoVendor {
           pname = "${finalAttrs.pname}-nd-jf";
           inherit (finalAttrs) version src;
           cargoRoot = "${finalAttrs.cargoRoot}/jf";
-          hash = "sha256-yiznIyoTfLhfXl6wctvCULj9T+eHqjAL67NX2D1VUH4=";
+          hash = "sha256-93hRn8LDmdQqnBX+62XK7ytgxFhcMFBVBCw9qKFqWs0=";
         })
       ];
     };
diff --git a/pkgs/tools/system/netdata/use-local-corrosion.patch b/pkgs/tools/system/netdata/use-local-corrosion.patch
index df9240487f29..05856d0241ba 100644
--- a/pkgs/tools/system/netdata/use-local-corrosion.patch
+++ b/pkgs/tools/system/netdata/use-local-corrosion.patch
@@ -1,11 +1,10 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 34b1f55ad..3960ffea0 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -287,13 +287,7 @@ cmake_dependent_option(ENABLE_NETDATA_JOURNAL_FILE_READER "Enable netdata's jour
+diff --git a/packaging/cmake/Modules/NetdataRust.cmake b/packaging/cmake/Modules/NetdataRust.cmake
+--- a/packaging/cmake/Modules/NetdataRust.cmake
++++ b/packaging/cmake/Modules/NetdataRust.cmake
+@@ -44,13 +44,7 @@
+     unset(_nd_rustc_result)
+     unset(_nd_rustc_version)
  
- # Setup Rust/Corrosion for plugins that need it
- if(ENABLE_NETDATA_JOURNAL_FILE_READER OR ENABLE_PLUGIN_OTEL OR ENABLE_PLUGIN_NETFLOW)
 -    include(FetchContent)
 -    FetchContent_Declare(
 -        Corrosion
diff --git a/pkgs/tools/system/netdata/use-local-libbacktrace.patch b/pkgs/tools/system/netdata/use-local-libbacktrace.patch
index 5d5b3a39c1b4..521540c49c25 100644
--- a/pkgs/tools/system/netdata/use-local-libbacktrace.patch
+++ b/pkgs/tools/system/netdata/use-local-libbacktrace.patch
@@ -1,9 +1,8 @@
 diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 34b1f55ad..fd91d6e1c 100644
 --- a/CMakeLists.txt
 +++ b/CMakeLists.txt
-@@ -692,10 +692,6 @@ if(CMAKE_C_COMPILER_ID MATCHES "GNU|Clang")
-     message(STATUS "Added compiler and linker flags for better stack trace support")
+@@ -226,10 +226,6 @@
+   netdata_bundle_dlib()
  endif()
  
 -if(ENABLE_LIBBACKTRACE)
@@ -12,8 +11,11 @@ index 34b1f55ad..fd91d6e1c 100644
 -
  netdata_bundle_sqlite3()
  
- #
-@@ -2584,8 +2580,10 @@ if(OS_LINUX OR OS_WINDOWS)
+ netdata_detect_protobuf()
+diff --git a/src/libnetdata/CMakeLists.txt b/src/libnetdata/CMakeLists.txt
+--- a/src/libnetdata/CMakeLists.txt
++++ b/src/libnetdata/CMakeLists.txt
+@@ -152,8 +152,10 @@
      target_link_libraries(libnetdata PUBLIC netipc)
  endif()
  
diff --git a/pkgs/tools/system/netdata/use-local-sqlite.patch b/pkgs/tools/system/netdata/use-local-sqlite.patch
deleted file mode 100644
index 5813bcfc7428..000000000000
--- a/pkgs/tools/system/netdata/use-local-sqlite.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-diff --git a/packaging/cmake/Modules/NetdataSQLite.cmake b/packaging/cmake/Modules/NetdataSQLite.cmake
-index de3e0c0..b691e8a 100644
---- a/packaging/cmake/Modules/NetdataSQLite.cmake
-+++ b/packaging/cmake/Modules/NetdataSQLite.cmake
-@@ -19,6 +19,8 @@ set(SQLITE_GIT_SHA "92a6c5c3636faa021ecc3be5403a00f50f65eda7") # tag is: version
- 
- option(SQLITE_USE_GIT "Fetch SQLite sources via git clone instead of tarball" OFF)
- 
-+set(NETDATA_SQLITE_SOURCE_PATH "" CACHE FILEPATH "")
-+
- function(netdata_bundle_sqlite3)
-         message(STATUS "Preparing SQLite ${SQLITE_VERSION}")
- 
-@@ -28,7 +30,11 @@ function(netdata_bundle_sqlite3)
- 
-         file(MAKE_DIRECTORY "${sqlite_OUTPUT_DIR}")
- 
--        if(SQLITE_USE_GIT)
-+        if(NETDATA_SQLITE_SOURCE_PATH)
-+                set(SQLITE_FETCH_ARGS
-+                        URL "${NETDATA_SQLITE_SOURCE_PATH}"
-+                )
-+        elseif(SQLITE_USE_GIT)
-                 message(STATUS "Fetching SQLite via git clone")
-                 set(SQLITE_FETCH_ARGS
-                         GIT_REPOSITORY https://github.com/sqlite/sqlite.git
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 901036b7eb87..d21cfa6a2375 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2161,10 +2161,7 @@ with pkgs;
     )
   );
 
-  netdata = callPackage ../tools/system/netdata {
-    go = go_1_27;
-    buildGoModule = buildGo127Module;
-  };
+  netdata = callPackage ../tools/system/netdata { };
   netdataCloud = netdata.override {
     withCloudUi = true;
   };
