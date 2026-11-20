From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lomiri.trust-store: 2.0.2 -> 2.0.3
Date: Fri, 20 Nov 2026 00:16:32 +0000
Message-ID: <590678.patch.797dbdb4e7f0@nixpkgs.nixlore.dev>
In-Reply-To: <590678@nixpkgs.nixlore.dev>
References: <590678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590678/commits/797dbdb4e7f0ba3d2681f4916dde1f99b5eb1676
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...treewide-Switch-to-glog-CMake-module.patch |  57 ---------
 .../1001-trust-store-test-opt-out.patch       |  69 +++++++++++
 ...rust-store-test-installation-opt-out.patch |  65 ++++++++++
 .../development/trust-store/default.nix       | 113 ++++++++++--------
 4 files changed, 194 insertions(+), 110 deletions(-)
 delete mode 100644 pkgs/desktops/lomiri/development/trust-store/1001-treewide-Switch-to-glog-CMake-module.patch
 create mode 100644 pkgs/desktops/lomiri/development/trust-store/1001-trust-store-test-opt-out.patch
 create mode 100644 pkgs/desktops/lomiri/development/trust-store/1002-trust-store-test-installation-opt-out.patch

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
diff --git a/pkgs/desktops/lomiri/development/trust-store/1001-trust-store-test-opt-out.patch b/pkgs/desktops/lomiri/development/trust-store/1001-trust-store-test-opt-out.patch
new file mode 100644
index 000000000000..6f0dee2457df
--- /dev/null
+++ b/pkgs/desktops/lomiri/development/trust-store/1001-trust-store-test-opt-out.patch
@@ -0,0 +1,69 @@
+From 9c9565a55ce95bd88eee9a08861366e774e6bd4f Mon Sep 17 00:00:00 2001
+From: OPNA2608 <opna2608@protonmail.com>
+Date: Fri, 18 Dec 2026 18:18:22 +0100
+Subject: [PATCH 1/2] {CMakeLists.txt,3rd_party/xdg/CMakeLists.txt}: Allow
+ opting out of tests
+
+---
+ 3rd_party/xdg/CMakeLists.txt | 14 ++++++++------
+ CMakeLists.txt               |  8 +++++---
+ 2 files changed, 13 insertions(+), 9 deletions(-)
+
+diff --git a/3rd_party/xdg/CMakeLists.txt b/3rd_party/xdg/CMakeLists.txt
+index 96f55ad..edfe4c7 100644
+--- a/3rd_party/xdg/CMakeLists.txt
++++ b/3rd_party/xdg/CMakeLists.txt
+@@ -13,10 +13,12 @@ add_library(xdg xdg.cpp)
+ set_property(TARGET xdg PROPERTY CXX_STANDARD 11)
+ target_link_libraries(xdg ${Boost_LIBRARIES})
+ 
+-enable_testing()
+-add_definitions(-DBOOST_TEST_DYN_LINK -DBOOST_TEST_MAIN -DBOOST_TEST_MODULE=xdg)
+-add_executable(xdg_test xdg_test.cpp)
+-set_property(TARGET xdg_test PROPERTY CXX_STANDARD 11)
+-target_link_libraries(xdg_test xdg)
++include(CTest)
++if(BUILD_TESTING)
++    add_definitions(-DBOOST_TEST_DYN_LINK -DBOOST_TEST_MAIN -DBOOST_TEST_MODULE=xdg)
++    add_executable(xdg_test xdg_test.cpp)
++    set_property(TARGET xdg_test PROPERTY CXX_STANDARD 11)
++    target_link_libraries(xdg_test xdg)
+ 
+-add_test(xdg_test xdg_test)
++    add_test(xdg_test xdg_test)
++endif()
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index a61f9f7..2f23497 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -42,6 +42,8 @@ find_package(PkgConfig)
+ find_package(Boost COMPONENTS filesystem program_options REQUIRED)
+ find_package(glog REQUIRED)
+ 
++include(CTest)
++
+ add_subdirectory(3rd_party/xdg)
+ 
+ option(
+@@ -71,8 +73,6 @@ endif()
+ 
+ pkg_check_modules(PROCESS_CPP process-cpp REQUIRED)
+ 
+-include(CTest)
+-
+ include_directories(
+   include/
+   3rd_party/xdg
+@@ -86,6 +86,8 @@ add_subdirectory(data)
+ add_subdirectory(include)
+ add_subdirectory(po)
+ add_subdirectory(src)
+-add_subdirectory(tests)
++if(BUILD_TESTING)
++  add_subdirectory(tests)
++endif()
+ 
+ enable_coverage_report(trust_store_test)
+-- 
+2.56.1
+
diff --git a/pkgs/desktops/lomiri/development/trust-store/1002-trust-store-test-installation-opt-out.patch b/pkgs/desktops/lomiri/development/trust-store/1002-trust-store-test-installation-opt-out.patch
new file mode 100644
index 000000000000..da7561961916
--- /dev/null
+++ b/pkgs/desktops/lomiri/development/trust-store/1002-trust-store-test-installation-opt-out.patch
@@ -0,0 +1,65 @@
+From 6cd93cb4b2d76e379fccd4d8b5512ff2b514bca8 Mon Sep 17 00:00:00 2001
+From: OPNA2608 <opna2608@protonmail.com>
+Date: Fri, 18 Dec 2026 18:27:30 +0100
+Subject: [PATCH] {CMakeLists.txt,tests/CMakeLists.txt}: Allow opting out of
+ test binaries installation
+
+---
+ CMakeLists.txt       |  4 ++++
+ tests/CMakeLists.txt | 20 ++++++++++++--------
+ 2 files changed, 16 insertions(+), 8 deletions(-)
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 2f23497..08d7299 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -54,6 +54,10 @@ option(
+   TRUST_STORE_WAYLAND_AGENT_ENABLED
+   "Enables a local agent implementation relying on Wayland."
+   ON)
++option(
++  TRUST_STORE_ENABLE_TESTS_INSTALLATION
++  "Whether test binaries should be installed."
++  ON)
+ 
+ if (TRUST_STORE_MIR_AGENT_ENABLED)
+   pkg_search_module(MIR_CLIENT REQUIRED mir1client mirclient)
+diff --git a/tests/CMakeLists.txt b/tests/CMakeLists.txt
+index 371894f..fc23e61 100644
+--- a/tests/CMakeLists.txt
++++ b/tests/CMakeLists.txt
+@@ -216,10 +216,12 @@ add_test(privilege_escalation_prevention_agent_test ${CMAKE_CURRENT_BINARY_DIR}/
+ # add_test(daemon_test ${CMAKE_CURRENT_BINARY_DIR}/daemon_test)
+ add_test(dbus_test ${CMAKE_CURRENT_BINARY_DIR}/dbus_test)
+ 
+-install(
+-  TARGETS trust_store_test remote_trust_store_test request_processor_test remote_agent_test cached_agent_test daemon_test dbus_test
+-  RUNTIME DESTINATION ${CMAKE_INSTALL_LIBDIR}/trust-store-tests
+-)
++if(TRUST_STORE_ENABLE_TESTS_INSTALLATION)
++  install(
++    TARGETS trust_store_test remote_trust_store_test request_processor_test remote_agent_test cached_agent_test daemon_test dbus_test
++    RUNTIME DESTINATION ${CMAKE_INSTALL_LIBDIR}/trust-store-tests
++  )
++endif()
+ 
+ # Test setups relying on optional build dependencies go here
+ if (TRUST_STORE_MIR_AGENT_ENABLED)
+@@ -258,8 +260,10 @@ if (TRUST_STORE_MIR_AGENT_ENABLED)
+   add_test(mir_agent_test ${CMAKE_CURRENT_BINARY_DIR}/mir_agent_test --gtest_filter=*-*requires_mir)
+   add_test(click_desktop_entry_app_name_resolver_test ${CMAKE_CURRENT_BINARY_DIR}/click_desktop_entry_app_name_resolver_test)
+ 
+-  install(
+-    TARGETS mir_agent_test
+-    RUNTIME DESTINATION ${CMAKE_INSTALL_LIBDIR}/trust-store-tests
+-  )
++  if(TRUST_STORE_ENABLE_TESTS_INSTALLATION)
++    install(
++      TARGETS mir_agent_test
++      RUNTIME DESTINATION ${CMAKE_INSTALL_LIBDIR}/trust-store-tests
++    )
++  endif()
+ endif ()
+-- 
+2.56.1
+
diff --git a/pkgs/desktops/lomiri/development/trust-store/default.nix b/pkgs/desktops/lomiri/development/trust-store/default.nix
index 4797ef512f5f..779302f137a1 100644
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
@@ -25,74 +24,67 @@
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
+  version = "2.0.3";
 
   src = fetchFromGitLab {
     owner = "ubports";
     repo = "development/core/trust-store";
     rev = finalAttrs.version;
-    hash = "sha256-tVwqBu4py8kdydyKECZfLvcLijpZSQszeo8ytTDagy0=";
+    hash = "sha256-L9UnqnpDqVOqzkRejzlw4BGSTaS+mT/h8CCV8vo0T4c=";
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
 
   patches = [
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
+    # Allow opting out of test building based on BUILD_TESTING, and test intallation based on TRUST_STORE_ENABLE_TESTS_INSTALLATION
+    # Remove when https://gitlab.com/ubports/development/core/trust-store/-/merge_requests/32 merged & in release
+    ./1001-trust-store-test-opt-out.patch
+    ./1002-trust-store-test-installation-opt-out.patch
   ];
 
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
@@ -102,43 +94,58 @@ stdenv.mkDerivation (finalAttrs: {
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
+      versionCheck = true;
+    };
     updateScript = gitUpdater { };
   };
 
