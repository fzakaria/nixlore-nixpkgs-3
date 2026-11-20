From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lomiri.trust-store: 2.0.2 -> 2.0.4
Date: Fri, 20 Nov 2026 00:16:32 +0000
Message-ID: <590678.patch.ed8e925444ba@nixpkgs.nixlore.dev>
In-Reply-To: <590678@nixpkgs.nixlore.dev>
References: <590678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590678/commits/ed8e925444ba9d7ce51e7a4f863d79091a7e0ca8
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...treewide-Switch-to-glog-CMake-module.patch |  57 ---------
 .../development/trust-store/default.nix       | 113 +++++++++---------
 2 files changed, 57 insertions(+), 113 deletions(-)
 delete mode 100644 pkgs/desktops/lomiri/development/trust-store/1001-treewide-Switch-to-glog-CMake-module.patch

diff --git a/pkgs/desktops/lomiri/development/trust-store/1001-treewide-Switch-to-glog-CMake-module.patch b/pkgs/desktops/lomiri/development/trust-store/1001-treewide-Switch-to-glog-CMake-module.patch
deleted file mode 100644
index f6116003151f..000000000000
--- a/pkgs/desktops/lomiri/development/trust-store/1001-treewide-Switch-to-glog-CMake-module.patch
+++ /dev/null
@@ -1,57 +0,0 @@
-From dbd44fbdc580a83ce7fb67fe8d2c87acee087cb0 Mon Sep 17 00:00:00 2001
-From: OPNA2608 <opna2608@protonmail.com>
-Date: Mon, 20 Jan 2025 19:25:00 +0100
-Subject: [PATCH] treewide: Switch to glog CMake module
-
----
- CMakeLists.txt     | 5 ++---
- src/CMakeLists.txt | 2 +-
- 2 files changed, 3 insertions(+), 4 deletions(-)
-
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 6f03c1c..b58d8ab 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -38,8 +38,9 @@ IF(CMAKE_BUILD_TYPE MATCHES [cC][oO][vV][eE][rR][aA][gG][eE])
-   SET(CMAKE_SHARED_LINKER_FLAGS "${CMAKE_SHARED_LINKER_FLAGS} -ftest-coverage -fprofile-arcs" )
- ENDIF(CMAKE_BUILD_TYPE MATCHES [cC][oO][vV][eE][rR][aA][gG][eE])
- 
--find_package(PkgConfig)
-+find_package(PkgConfig REQUIRED)
- find_package(Boost COMPONENTS filesystem program_options system REQUIRED)
-+find_package(glog REQUIRED)
- 
- add_subdirectory(3rd_party/xdg)
- 
-@@ -56,7 +57,6 @@ if (TRUST_STORE_MIR_AGENT_ENABLED)
-   )
- endif()
- 
--pkg_check_modules(GLOG libglog REQUIRED)
- pkg_check_modules(PROCESS_CPP process-cpp REQUIRED)
- 
- include(CTest)
-@@ -66,7 +66,6 @@ include_directories(
-   3rd_party/xdg
- 
-   ${GFLAGS_INCLUDE_DIRS}
--  ${GLOG_INCLUDE_DIRS}
-   ${PROCESS_CPP_INCLUDE_DIRS}
- )
- 
-diff --git a/src/CMakeLists.txt b/src/CMakeLists.txt
-index ac87e7f..416549c 100644
---- a/src/CMakeLists.txt
-+++ b/src/CMakeLists.txt
-@@ -211,7 +211,7 @@ target_link_libraries(
-   ${Boost_LIBRARIES}
-   ${DBUS_LIBRARIES}
-   ${GFLAGS_LDFLAGS}
--  ${GLOG_LDFLAGS}
-+  glog::glog
-   ${GLIB_LDFLAGS}
-   ${GOBJECT_LDFLAGS}
-   ${LIBAPPARMOR_LDFLAGS}
--- 
-2.47.1
-
diff --git a/pkgs/desktops/lomiri/development/trust-store/default.nix b/pkgs/desktops/lomiri/development/trust-store/default.nix
index 4797ef512f5f..042c24d054d1 100644
--- a/pkgs/desktops/lomiri/development/trust-store/default.nix
+++ b/pkgs/desktops/lomiri/development/trust-store/default.nix
@@ -2,14 +2,13 @@
   stdenv,
   lib,
   fetchFromGitLab,
-  fetchpatch,
   gitUpdater,
+  makeFontsConf,
   testers,
-  # Uses boost/asio/io_service.hpp
-  # Waiting for https://gitlab.com/ubports/development/core/trust-store/-/merge_requests/19 to get finished & merged
-  boost186,
+  boost,
   cmake,
   cmake-extras,
+  ctestCheckHook,
   dbus,
   dbus-cpp,
   doxygen,
@@ -25,74 +24,60 @@
   qtbase,
   qtdeclarative,
   validatePkgConfig,
+  wayland,
+  writableTmpDirAsHomeHook,
+  withDocumentation ? true,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "trust-store";
-  version = "2.0.2";
+  version = "2.0.4";
 
   src = fetchFromGitLab {
     owner = "ubports";
     repo = "development/core/trust-store";
     rev = finalAttrs.version;
-    hash = "sha256-tVwqBu4py8kdydyKECZfLvcLijpZSQszeo8ytTDagy0=";
+    hash = "sha256-euqL2B5rtvJT+QyaYSmjxLZgwV6WG7Axjn4rFQio/es=";
   };
 
   outputs = [
     "out"
     "dev"
-    "doc"
     "bin"
+  ]
+  ++ lib.optionals withDocumentation [
+    "doc"
   ];
 
-  patches = [
-    # Remove when version > 2.0.2
-    (fetchpatch {
-      name = "0001-trust-store-Fix-boost-184-compat.patch";
-      url = "https://gitlab.com/ubports/development/core/trust-store/-/commit/569f6b35d8bcdb2ae5ff84549cd92cfc0899675b.patch";
-      hash = "sha256-3lrdVIzscXGiLKwftC5oECICVv3sBoS4UedfRHx7uOs=";
-    })
-
-    # Fix compatibility with glog 0.7.x
-    # Remove when https://gitlab.com/ubports/development/core/trust-store/-/merge_requests/18 merged & in release
-    ./1001-treewide-Switch-to-glog-CMake-module.patch
-
-    # Fix compatibility with CMake 4 and beyond (for now)
-    # Remove when version > 2.0.2
-    (fetchpatch {
-      name = "1002-trust-store-CMakeLists.txt-Bump-minimum-version-to-3.10.patch";
-      url = "https://gitlab.com/ubports/development/core/trust-store/-/commit/64bc51f45e1407f16d389120508c2bcddf9e0d5b.patch";
-      hash = "sha256-+ZkTQd6wphd29dTmEIBI7nADFjPQD5012/FVFOtdGbI=";
-    })
-  ];
-
-  postPatch = ''
+  postPatch =
     # pkg-config patching hook expects prefix variable
-    substituteInPlace data/trust-store.pc.in \
-      --replace-fail 'libdir=''${exec_prefix}' 'libdir=''${prefix}' \
-      --replace-fail 'includedir=''${exec_prefix}' 'includedir=''${prefix}'
-
-    substituteInPlace src/core/trust/terminal_agent.h \
-      --replace-fail '/bin/whiptail' '${lib.getExe' newt "whiptail"}'
-  ''
-  + lib.optionalString (!finalAttrs.finalPackage.doCheck) ''
-    substituteInPlace CMakeLists.txt \
-      --replace-fail 'add_subdirectory(tests)' ""
-  '';
-
+    ''
+      substituteInPlace data/trust-store.pc.in \
+        --replace-fail 'libdir=''${exec_prefix}' 'libdir=''${prefix}' \
+        --replace-fail 'includedir=''${exec_prefix}' 'includedir=''${prefix}'
+    ''
+    + ''
+      substituteInPlace src/core/trust/terminal_agent.h \
+        --replace-fail '/bin/whiptail' '${lib.getExe' newt "whiptail"}'
+    '';
+
+  __structuredAttrs = true;
   strictDeps = true;
 
   nativeBuildInputs = [
     cmake
-    doxygen
     gettext
-    graphviz
     pkg-config
     validatePkgConfig
+  ]
+  ++ lib.optionals withDocumentation [
+    doxygen
+    graphviz
+    writableTmpDirAsHomeHook # silencing fontconfig warnings
   ];
 
   buildInputs = [
-    boost186
+    boost
     cmake-extras
     dbus-cpp
     glog
@@ -102,43 +87,59 @@ stdenv.mkDerivation (finalAttrs: {
     properties-cpp
     qtbase
     qtdeclarative
+    wayland
   ];
 
   nativeCheckInputs = [
+    ctestCheckHook
     dbus
+    writableTmpDirAsHomeHook
   ];
 
   checkInputs = [
     gtest
   ];
 
+  # Library
   dontWrapQtApps = true;
 
   cmakeFlags = [
+    # Enabled so we can find & report issues before upstream runs into them (Ubuntu LTS bases)
+    (lib.strings.cmakeBool "ENABLE_WERROR" true)
+    (lib.strings.cmakeBool "TRUST_STORE_ENABLE_DOC_GENERATION" withDocumentation)
+    (lib.strings.cmakeBool "TRUST_STORE_ENABLE_TESTS_INSTALLATION" false)
     # Requires mirclient API, unavailable in Mir 2.x
     # https://gitlab.com/ubports/development/core/trust-store/-/issues/2
-    (lib.cmakeBool "TRUST_STORE_MIR_AGENT_ENABLED" false)
-    (lib.cmakeBool "TRUST_STORE_ENABLE_DOC_GENERATION" true)
-    # error: moving a temporary object prevents copy elision
-    (lib.cmakeBool "ENABLE_WERROR" false)
+    (lib.strings.cmakeBool "TRUST_STORE_MIR_AGENT_ENABLED" false)
+    (lib.strings.cmakeBool "TRUST_STORE_WAYLAND_AGENT_ENABLED" true)
   ];
 
-  # Not working
-  # - remote_agent_test cases using unix domain socket fail to do *something*, with std::system_error "Invalid argument" + follow-up "No such file or directory".
-  #   potentially something broken/missing on our end
-  # - dbus_test hangs indefinitely waiting for a std::future, not provicient enough to debug this.
-  #   same hang on upstream CI
-  doCheck = false;
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+
+  disabledTests = [
+    # Getting an std::system_error with "Invalid argument", I *think* from aa_get_task_con_app_id_resolver.
+    # We don't really use AppArmor, and especially not in the test sandbox.
+    "remote_agent_test"
+  ];
 
   preCheck = ''
-    export XDG_DATA_HOME=$TMPDIR
+    export XDG_DATA_HOME=$HOME
   '';
 
   # Starts & talks to DBus
   enableParallelChecking = false;
 
+  env = lib.optionalAttrs withDocumentation {
+    # silence fontconfig warnings
+    FONTCONFIG_FILE = makeFontsConf { fontDirectories = [ ]; };
+  };
+
   passthru = {
-    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+    tests.pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+      # Version not bumped during 2.0.4 release
+      versionCheck = false;
+    };
     updateScript = gitUpdater { };
   };
 
