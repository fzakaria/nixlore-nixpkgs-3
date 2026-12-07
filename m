From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/67] rocmPackages_10.rocprofiler-sdk: 7.2.4 -> 10.0
Date: Mon, 07 Dec 2026 13:05:25 +0000
Message-ID: <598757.patch.b522e739af2e@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757/commits/b522e739af2e9a6c6a46ba2b6841e04144571757
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207130525.n5BqoR2EiDSkCk_rdxz9vMAFLvQ-n0RGyQeltcyzyQY@z>

Notes: minimal version of https://github.com/ROCm/rocm-systems/pull/7789
applied to break init loop. For 10.2 the upstream PR can be applied as
patch and removed for 10.3
---
 pkgs/development/rocm-modules/10/default.nix  |   3 +-
 ...-allow-using-system-elfio-dependency.patch |  70 +++++
 ...missing-CPackComponent-cmake-include.patch |  25 --
 ...2-allow-using-system-otf2-dependency.patch |  54 ++++
 ...2-allow-using-system-yaml-dependency.patch |  68 -----
 ...-allow-using-system-elfio-dependency.patch |  70 -----
 ...3-allow-using-system-json-dependency.patch |  54 ++++
 ...4-allow-using-system-otf2-dependency.patch |  54 ----
 .../0004-fix-amd-comgr-resolution.patch       | 210 ++++++++++++++
 ...5-allow-using-system-json-dependency.patch |  54 ----
 .../0005-break-init-deadlock.patch            |  31 +++
 .../0006-fix-amd-comgr-resolution.patch       | 154 -----------
 ...x-libdrm-and-sqlite-cmake-references.patch |  71 +++++
 .../0007-fix-gtest-wiring.patch               |  38 +++
 ...udes-and-api-changes-with-fmt-v12.2..patch | 260 ------------------
 ...ilation-errors-from-missing-includes.patch |  93 -------
 .../0008-fix-missing-imports.patch            |  39 +++
 ...ocprofiler-sdk-guard-ompt-auto-start.patch |  50 ----
 .../0009-silence-test-warning.patch           |  25 ++
 .../10/rocprofiler-sdk/default.nix            |  94 +++----
 .../10/rocprofiler-sdk/fstream-include.patch  |  36 +++
 21 files changed, 677 insertions(+), 876 deletions(-)
 create mode 100644 pkgs/development/rocm-modules/10/rocprofiler-sdk/0001-allow-using-system-elfio-dependency.patch
 delete mode 100644 pkgs/development/rocm-modules/10/rocprofiler-sdk/0001-fix-missing-CPackComponent-cmake-include.patch
 create mode 100644 pkgs/development/rocm-modules/10/rocprofiler-sdk/0002-allow-using-system-otf2-dependency.patch
 delete mode 100644 pkgs/development/rocm-modules/10/rocprofiler-sdk/0002-allow-using-system-yaml-dependency.patch
 delete mode 100644 pkgs/development/rocm-modules/10/rocprofiler-sdk/0003-allow-using-system-elfio-dependency.patch
 create mode 100644 pkgs/development/rocm-modules/10/rocprofiler-sdk/0003-allow-using-system-json-dependency.patch
 delete mode 100644 pkgs/development/rocm-modules/10/rocprofiler-sdk/0004-allow-using-system-otf2-dependency.patch
 create mode 100644 pkgs/development/rocm-modules/10/rocprofiler-sdk/0004-fix-amd-comgr-resolution.patch
 delete mode 100644 pkgs/development/rocm-modules/10/rocprofiler-sdk/0005-allow-using-system-json-dependency.patch
 create mode 100644 pkgs/development/rocm-modules/10/rocprofiler-sdk/0005-break-init-deadlock.patch
 delete mode 100644 pkgs/development/rocm-modules/10/rocprofiler-sdk/0006-fix-amd-comgr-resolution.patch
 create mode 100644 pkgs/development/rocm-modules/10/rocprofiler-sdk/0006-fix-libdrm-and-sqlite-cmake-references.patch
 create mode 100644 pkgs/development/rocm-modules/10/rocprofiler-sdk/0007-fix-gtest-wiring.patch
 delete mode 100644 pkgs/development/rocm-modules/10/rocprofiler-sdk/0007-fix-missing-includes-and-api-changes-with-fmt-v12.2..patch
 delete mode 100644 pkgs/development/rocm-modules/10/rocprofiler-sdk/0008-fix-compilation-errors-from-missing-includes.patch
 create mode 100644 pkgs/development/rocm-modules/10/rocprofiler-sdk/0008-fix-missing-imports.patch
 delete mode 100644 pkgs/development/rocm-modules/10/rocprofiler-sdk/0009-rocprofiler-sdk-guard-ompt-auto-start.patch
 create mode 100644 pkgs/development/rocm-modules/10/rocprofiler-sdk/0009-silence-test-warning.patch
 create mode 100644 pkgs/development/rocm-modules/10/rocprofiler-sdk/fstream-include.patch

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 0367c7e03217..656fd9cc7d5c 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -97,7 +97,8 @@ let
       rocprofiler = self.callPackage ./rocprofiler {
         inherit (llvm) clang;
       };
-      #rocprofiler-sdk = self.callPackage ./rocprofiler-sdk { };
+
+      rocprofiler-sdk = self.callPackage ./rocprofiler-sdk { };
 
       rocprof-compute-viewer = self.callPackage ./rocprof-compute-viewer { };
 
diff --git a/pkgs/development/rocm-modules/10/rocprofiler-sdk/0001-allow-using-system-elfio-dependency.patch b/pkgs/development/rocm-modules/10/rocprofiler-sdk/0001-allow-using-system-elfio-dependency.patch
new file mode 100644
index 000000000000..8de9a2a6ecf5
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/rocprofiler-sdk/0001-allow-using-system-elfio-dependency.patch
@@ -0,0 +1,70 @@
+From cb52b3b0d68714d7168e8c769609f4d09df9b750 Mon Sep 17 00:00:00 2001
+From: Anund <anundm@gmail.com>
+Date: Sun, 11 Oct 2026 17:29:50 +1100
+Subject: [PATCH 1/9] allow using system elfio dependency
+
+---
+ cmake/rocprofiler_options.cmake |  2 ++
+ external/CMakeLists.txt         | 33 +++++++++++++++++++--------------
+ 2 files changed, 21 insertions(+), 14 deletions(-)
+
+diff --git a/cmake/rocprofiler_options.cmake b/cmake/rocprofiler_options.cmake
+index 8805fe4fcce..4e6876e2d7c 100644
+--- a/cmake/rocprofiler_options.cmake
++++ b/cmake/rocprofiler_options.cmake
+@@ -74,6 +74,8 @@ rocprofiler_add_option(ROCPROFILER_BUILD_GOTCHA
+                        "Enable building gotcha library internally" ON)
+ rocprofiler_add_option(ROCPROFILER_BUILD_YAML_CPP
+                        "Enable building yaml-cpp library internally" ON)
++rocprofiler_add_option(ROCPROFILER_BUILD_ELFIO
++                       "Enable building ELFIO library internally" ON)
+ if(ROCPROFILER_BUILD_TESTS)
+     rocprofiler_add_option(
+         ROCPROFILER_BUILD_GTEST
+diff --git a/external/CMakeLists.txt b/external/CMakeLists.txt
+index a86f0ecefab..9b18222f01d 100644
+--- a/external/CMakeLists.txt
++++ b/external/CMakeLists.txt
+@@ -208,20 +208,25 @@ target_link_libraries(
+     INTERFACE $<BUILD_INTERFACE:rocprofiler-sdk-perfetto-static-library>)
+ 
+ # ELFIO
+-rocprofiler_checkout_git_submodule(
+-    RECURSIVE
+-    RELATIVE_PATH external/elfio
+-    WORKING_DIRECTORY ${PROJECT_SOURCE_DIR}
+-    REPO_URL https://github.com/serge1/ELFIO.git
+-    REPO_BRANCH "Release_3.12")
+-
+-set(ELFIO_BUILD_EXAMPLES OFF)
+-set(ELFIO_BUILD_TESTS OFF)
+-add_subdirectory(elfio EXCLUDE_FROM_ALL)
+-if(TARGET rocprofiler-sdk-elfio)
+-    get_target_property(ELFIO_INCLUDE_DIR elfio::elfio INTERFACE_INCLUDE_DIRECTORIES)
+-    target_include_directories(rocprofiler-sdk-elfio SYSTEM
+-                               INTERFACE ${ELFIO_INCLUDE_DIR})
++if(ROCPROFILER_BUILD_ELFIO)
++    rocprofiler_checkout_git_submodule(
++        RECURSIVE
++        RELATIVE_PATH external/elfio
++        WORKING_DIRECTORY ${PROJECT_SOURCE_DIR}
++        REPO_URL https://github.com/serge1/ELFIO.git
++        REPO_BRANCH "Release_3.12")
++
++    set(ELFIO_BUILD_EXAMPLES OFF)
++    set(ELFIO_BUILD_TESTS OFF)
++    add_subdirectory(elfio EXCLUDE_FROM_ALL)
++    if(TARGET rocprofiler-sdk-elfio)
++        get_target_property(ELFIO_INCLUDE_DIR elfio::elfio INTERFACE_INCLUDE_DIRECTORIES)
++        target_include_directories(rocprofiler-sdk-elfio SYSTEM
++                                   INTERFACE ${ELFIO_INCLUDE_DIR})
++    endif()
++else()
++    find_package(elfio REQUIRED GLOBAL)
++    target_link_libraries(rocprofiler-sdk-elfio INTERFACE elfio::elfio)
+ endif()
+ 
+ #
+-- 
+2.56.1
+
diff --git a/pkgs/development/rocm-modules/10/rocprofiler-sdk/0001-fix-missing-CPackComponent-cmake-include.patch b/pkgs/development/rocm-modules/10/rocprofiler-sdk/0001-fix-missing-CPackComponent-cmake-include.patch
deleted file mode 100644
index 1e65ac7a76ee..000000000000
--- a/pkgs/development/rocm-modules/10/rocprofiler-sdk/0001-fix-missing-CPackComponent-cmake-include.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-From 5ae420cc204d0afb1ad388ddbceec237a4164569 Mon Sep 17 00:00:00 2001
-From: Anund <anundm@gmail.com>
-Date: Sun, 11 Oct 2026 17:28:05 +1100
-Subject: [PATCH 1/8] fix missing CPackComponent cmake include
-
----
- cmake/rocprofiler_config_packaging.cmake | 2 ++
- 1 file changed, 2 insertions(+)
-
-diff --git a/cmake/rocprofiler_config_packaging.cmake b/cmake/rocprofiler_config_packaging.cmake
-index 84c2ecf230..55d9f58f38 100644
---- a/cmake/rocprofiler_config_packaging.cmake
-+++ b/cmake/rocprofiler_config_packaging.cmake
-@@ -126,6 +126,8 @@ endif()
- list(APPEND _DEB_PACKAGE_DEPENDS ${ROCPROFILER_CPACK_DEBIAN_PACKAGE_DEPENDS})
- list(APPEND _RPM_PACKAGE_REQUIRES ${ROCPROFILER_CPACK_RPM_PACKAGE_REQUIRES})
- 
-+include(CPackComponent)
-+
- foreach(COMPONENT_GROUP ${ROCPROFILER_COMPONENT_GROUPS})
-     set(_DEP "${COMPONENT_DEP_${COMPONENT_GROUP}}")
-     set(_NAME "${COMPONENT_NAME_${COMPONENT_GROUP}}")
--- 
-2.55.0
-
diff --git a/pkgs/development/rocm-modules/10/rocprofiler-sdk/0002-allow-using-system-otf2-dependency.patch b/pkgs/development/rocm-modules/10/rocprofiler-sdk/0002-allow-using-system-otf2-dependency.patch
new file mode 100644
index 000000000000..6c8c392c7c7d
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/rocprofiler-sdk/0002-allow-using-system-otf2-dependency.patch
@@ -0,0 +1,54 @@
+From e411ce266ae80bdd2e0984076142d61d4478cfd8 Mon Sep 17 00:00:00 2001
+From: Anund <anundm@gmail.com>
+Date: Sun, 11 Oct 2026 17:30:13 +1100
+Subject: [PATCH 2/9] allow using system otf2 dependency
+
+---
+ cmake/rocprofiler_options.cmake |  2 ++
+ external/CMakeLists.txt         | 17 +++++++++--------
+ 2 files changed, 11 insertions(+), 8 deletions(-)
+
+diff --git a/cmake/rocprofiler_options.cmake b/cmake/rocprofiler_options.cmake
+index 4e6876e2d7c..cf5198911a0 100644
+--- a/cmake/rocprofiler_options.cmake
++++ b/cmake/rocprofiler_options.cmake
+@@ -76,6 +76,8 @@ rocprofiler_add_option(ROCPROFILER_BUILD_YAML_CPP
+                        "Enable building yaml-cpp library internally" ON)
+ rocprofiler_add_option(ROCPROFILER_BUILD_ELFIO
+                        "Enable building ELFIO library internally" ON)
++rocprofiler_add_option(ROCPROFILER_BUILD_OTF2
++                       "Enable building OTF2 library internally" ON)
+ if(ROCPROFILER_BUILD_TESTS)
+     rocprofiler_add_option(
+         ROCPROFILER_BUILD_GTEST
+diff --git a/external/CMakeLists.txt b/external/CMakeLists.txt
+index 9b18222f01d..c3d784f9406 100644
+--- a/external/CMakeLists.txt
++++ b/external/CMakeLists.txt
+@@ -232,14 +232,15 @@ endif()
+ #
+ # OTF2
+ #
+-add_subdirectory(otf2)
+-
+-rocprofiler_checkout_git_submodule(
+-    RECURSIVE
+-    RELATIVE_PATH external/json
+-    WORKING_DIRECTORY ${PROJECT_SOURCE_DIR}
+-    REPO_URL https://github.com/nlohmann/json.git
+-    REPO_BRANCH "develop")
++if(ROCPROFILER_BUILD_OTF2)
++    add_subdirectory(otf2)
++else()
++    find_package(PkgConfig REQUIRED)
++    pkg_check_modules(OTF2 REQUIRED IMPORTED_TARGET otf2)
++    add_library(otf2 INTERFACE)
++    add_library(otf2::otf2 ALIAS otf2)
++    target_link_libraries(otf2 INTERFACE PkgConfig::OTF2)
++endif()
+ 
+ #
+ # JSON
+-- 
+2.56.1
+
diff --git a/pkgs/development/rocm-modules/10/rocprofiler-sdk/0002-allow-using-system-yaml-dependency.patch b/pkgs/development/rocm-modules/10/rocprofiler-sdk/0002-allow-using-system-yaml-dependency.patch
deleted file mode 100644
index 3fa335a25eb9..000000000000
--- a/pkgs/development/rocm-modules/10/rocprofiler-sdk/0002-allow-using-system-yaml-dependency.patch
+++ /dev/null
@@ -1,68 +0,0 @@
-From 0477671140ffc3d1b50e1cca69f107b51112faa8 Mon Sep 17 00:00:00 2001
-From: Anund <anundm@gmail.com>
-Date: Sun, 11 Oct 2026 17:29:27 +1100
-Subject: [PATCH 2/8] allow using system yaml dependency
-
----
- cmake/rocprofiler_options.cmake |  2 ++
- external/CMakeLists.txt         | 29 +++++++++++++++++------------
- 2 files changed, 19 insertions(+), 12 deletions(-)
-
-diff --git a/cmake/rocprofiler_options.cmake b/cmake/rocprofiler_options.cmake
-index 08d1032635..faee11049f 100644
---- a/cmake/rocprofiler_options.cmake
-+++ b/cmake/rocprofiler_options.cmake
-@@ -65,6 +65,8 @@ rocprofiler_add_option(ROCPROFILER_BUILD_PYBIND11
-                        "Enable building pybind11 library internally" ON)
- rocprofiler_add_option(ROCPROFILER_BUILD_GOTCHA
-                        "Enable building gotcha library internally" ON)
-+rocprofiler_add_option(ROCPROFILER_BUILD_YAML_CPP
-+                       "Enable building yaml-cpp library internally" ON)
- if(ROCPROFILER_BUILD_TESTS)
-     rocprofiler_add_option(
-         ROCPROFILER_BUILD_GTEST
-diff --git a/external/CMakeLists.txt b/external/CMakeLists.txt
-index 5bee3dc032..cab59c07bd 100644
---- a/external/CMakeLists.txt
-+++ b/external/CMakeLists.txt
-@@ -131,20 +131,25 @@ if(NOT TARGET PTL::ptl-static)
-     add_subdirectory(ptl EXCLUDE_FROM_ALL)
- endif()
- 
--rocprofiler_checkout_git_submodule(
--    RECURSIVE
--    RELATIVE_PATH external/yaml-cpp
--    WORKING_DIRECTORY ${PROJECT_SOURCE_DIR}
--    REPO_URL https://github.com/jbeder/yaml-cpp.git
--    REPO_BRANCH "master")
-+if(ROCPROFILER_BUILD_YAML_CPP)
-+    rocprofiler_checkout_git_submodule(
-+        RECURSIVE
-+        RELATIVE_PATH external/yaml-cpp
-+        WORKING_DIRECTORY ${PROJECT_SOURCE_DIR}
-+        REPO_URL https://github.com/jbeder/yaml-cpp.git
-+        REPO_BRANCH "master")
- 
--add_subdirectory(yaml-cpp EXCLUDE_FROM_ALL)
-+    add_subdirectory(yaml-cpp EXCLUDE_FROM_ALL)
- 
--target_link_libraries(rocprofiler-sdk-yaml-cpp
--                      INTERFACE $<BUILD_INTERFACE:yaml-cpp::yaml-cpp>)
--target_include_directories(
--    rocprofiler-sdk-yaml-cpp
--    INTERFACE $<BUILD_INTERFACE:${PROJECT_SOURCE_DIR}/external/yaml-cpp/include>)
-+    target_link_libraries(rocprofiler-sdk-yaml-cpp
-+                          INTERFACE $<BUILD_INTERFACE:yaml-cpp::yaml-cpp>)
-+    target_include_directories(
-+        rocprofiler-sdk-yaml-cpp
-+        INTERFACE $<BUILD_INTERFACE:${PROJECT_SOURCE_DIR}/external/yaml-cpp/include>)
-+else()
-+    find_package(yaml-cpp 0.8.0 REQUIRED)
-+    target_link_libraries(rocprofiler-sdk-yaml-cpp INTERFACE yaml-cpp::yaml-cpp)
-+endif()
- 
- # checkout submodule if not already checked out or clone repo if no .gitmodules file
- rocprofiler_checkout_git_submodule(
--- 
-2.55.0
-
diff --git a/pkgs/development/rocm-modules/10/rocprofiler-sdk/0003-allow-using-system-elfio-dependency.patch b/pkgs/development/rocm-modules/10/rocprofiler-sdk/0003-allow-using-system-elfio-dependency.patch
deleted file mode 100644
index 702f380edb42..000000000000
--- a/pkgs/development/rocm-modules/10/rocprofiler-sdk/0003-allow-using-system-elfio-dependency.patch
+++ /dev/null
@@ -1,70 +0,0 @@
-From 27cec58fefe73c26ccca212ebbc002a0b9c1bfa5 Mon Sep 17 00:00:00 2001
-From: Anund <anundm@gmail.com>
-Date: Sun, 11 Oct 2026 17:29:50 +1100
-Subject: [PATCH 3/8] allow using system elfio dependency
-
----
- cmake/rocprofiler_options.cmake |  2 ++
- external/CMakeLists.txt         | 33 +++++++++++++++++++--------------
- 2 files changed, 21 insertions(+), 14 deletions(-)
-
-diff --git a/cmake/rocprofiler_options.cmake b/cmake/rocprofiler_options.cmake
-index faee11049f..a09af6c2c9 100644
---- a/cmake/rocprofiler_options.cmake
-+++ b/cmake/rocprofiler_options.cmake
-@@ -67,6 +67,8 @@ rocprofiler_add_option(ROCPROFILER_BUILD_GOTCHA
-                        "Enable building gotcha library internally" ON)
- rocprofiler_add_option(ROCPROFILER_BUILD_YAML_CPP
-                        "Enable building yaml-cpp library internally" ON)
-+rocprofiler_add_option(ROCPROFILER_BUILD_ELFIO
-+                       "Enable building ELFIO library internally" ON)
- if(ROCPROFILER_BUILD_TESTS)
-     rocprofiler_add_option(
-         ROCPROFILER_BUILD_GTEST
-diff --git a/external/CMakeLists.txt b/external/CMakeLists.txt
-index cab59c07bd..a75229edf3 100644
---- a/external/CMakeLists.txt
-+++ b/external/CMakeLists.txt
-@@ -201,20 +201,25 @@ target_link_libraries(
-     INTERFACE $<BUILD_INTERFACE:rocprofiler-sdk-perfetto-static-library>)
- 
- # ELFIO
--rocprofiler_checkout_git_submodule(
--    RECURSIVE
--    RELATIVE_PATH external/elfio
--    WORKING_DIRECTORY ${PROJECT_SOURCE_DIR}
--    REPO_URL https://github.com/serge1/ELFIO.git
--    REPO_BRANCH "Release_3.12")
--
--set(ELFIO_BUILD_EXAMPLES OFF)
--set(ELFIO_BUILD_TESTS OFF)
--add_subdirectory(elfio EXCLUDE_FROM_ALL)
--if(TARGET rocprofiler-sdk-elfio)
--    get_target_property(ELFIO_INCLUDE_DIR elfio::elfio INTERFACE_INCLUDE_DIRECTORIES)
--    target_include_directories(rocprofiler-sdk-elfio SYSTEM
--                               INTERFACE ${ELFIO_INCLUDE_DIR})
-+if(ROCPROFILER_BUILD_ELFIO)
-+    rocprofiler_checkout_git_submodule(
-+        RECURSIVE
-+        RELATIVE_PATH external/elfio
-+        WORKING_DIRECTORY ${PROJECT_SOURCE_DIR}
-+        REPO_URL https://github.com/serge1/ELFIO.git
-+        REPO_BRANCH "Release_3.12")
-+
-+    set(ELFIO_BUILD_EXAMPLES OFF)
-+    set(ELFIO_BUILD_TESTS OFF)
-+    add_subdirectory(elfio EXCLUDE_FROM_ALL)
-+    if(TARGET rocprofiler-sdk-elfio)
-+        get_target_property(ELFIO_INCLUDE_DIR elfio::elfio INTERFACE_INCLUDE_DIRECTORIES)
-+        target_include_directories(rocprofiler-sdk-elfio SYSTEM
-+                                   INTERFACE ${ELFIO_INCLUDE_DIR})
-+    endif()
-+else()
-+    find_package(elfio REQUIRED GLOBAL)
-+    target_link_libraries(rocprofiler-sdk-elfio INTERFACE elfio::elfio)
- endif()
- 
- #
--- 
-2.55.0
-
diff --git a/pkgs/development/rocm-modules/10/rocprofiler-sdk/0003-allow-using-system-json-dependency.patch b/pkgs/development/rocm-modules/10/rocprofiler-sdk/0003-allow-using-system-json-dependency.patch
new file mode 100644
index 000000000000..7ddf5170afc0
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/rocprofiler-sdk/0003-allow-using-system-json-dependency.patch
@@ -0,0 +1,54 @@
+From 2dcaa0a51dafe631987e213a2b9f587a4602d324 Mon Sep 17 00:00:00 2001
+From: Anund <anundm@gmail.com>
+Date: Sun, 11 Oct 2026 17:30:36 +1100
+Subject: [PATCH 3/9] allow using system json dependency
+
+---
+ cmake/rocprofiler_options.cmake |  2 ++
+ external/CMakeLists.txt         | 17 +++++++++++++++++
+ 2 files changed, 19 insertions(+)
+
+diff --git a/cmake/rocprofiler_options.cmake b/cmake/rocprofiler_options.cmake
+index cf5198911a0..309bbe05b07 100644
+--- a/cmake/rocprofiler_options.cmake
++++ b/cmake/rocprofiler_options.cmake
+@@ -78,6 +78,8 @@ rocprofiler_add_option(ROCPROFILER_BUILD_ELFIO
+                        "Enable building ELFIO library internally" ON)
+ rocprofiler_add_option(ROCPROFILER_BUILD_OTF2
+                        "Enable building OTF2 library internally" ON)
++rocprofiler_add_option(ROCPROFILER_BUILD_JSON
++                       "Enable building JSON library internally" ON)
+ if(ROCPROFILER_BUILD_TESTS)
+     rocprofiler_add_option(
+         ROCPROFILER_BUILD_GTEST
+diff --git a/external/CMakeLists.txt b/external/CMakeLists.txt
+index c3d784f9406..58dc1326e73 100644
+--- a/external/CMakeLists.txt
++++ b/external/CMakeLists.txt
+@@ -250,6 +250,23 @@ target_include_directories(
+     rocprofiler-sdk-json SYSTEM
+     INTERFACE $<BUILD_INTERFACE:${PROJECT_SOURCE_DIR}/external/json/include>)
+ 
++if(ROCPROFILER_BUILD_JSON)
++    rocprofiler_checkout_git_submodule(
++        RECURSIVE
++        RELATIVE_PATH external/json
++        WORKING_DIRECTORY ${PROJECT_SOURCE_DIR}
++        REPO_URL https://github.com/nlohmann/json.git
++        REPO_BRANCH "develop")
++
++    add_subdirectory(json)
++    target_include_directories(
++        rocprofiler-sdk-json SYSTEM
++        INTERFACE $<BUILD_INTERFACE:${PROJECT_SOURCE_DIR}/external/json/include>)
++else()
++    find_package(nlohmann_json REQUIRED GLOBAL)
++    target_link_libraries(rocprofiler-sdk-json INTERFACE nlohmann_json::nlohmann_json)
++endif()
++
+ #
+ # SQLite3
+ #
+-- 
+2.56.1
+
diff --git a/pkgs/development/rocm-modules/10/rocprofiler-sdk/0004-allow-using-system-otf2-dependency.patch b/pkgs/development/rocm-modules/10/rocprofiler-sdk/0004-allow-using-system-otf2-dependency.patch
deleted file mode 100644
index 61a2888f79f8..000000000000
--- a/pkgs/development/rocm-modules/10/rocprofiler-sdk/0004-allow-using-system-otf2-dependency.patch
+++ /dev/null
@@ -1,54 +0,0 @@
-From d2c8a5872c8d2af1bc8c203ad75f7c1c83cfb919 Mon Sep 17 00:00:00 2001
-From: Anund <anundm@gmail.com>
-Date: Sun, 11 Oct 2026 17:30:13 +1100
-Subject: [PATCH 4/8] allow using system otf2 dependency
-
----
- cmake/rocprofiler_options.cmake |  2 ++
- external/CMakeLists.txt         | 17 +++++++++--------
- 2 files changed, 11 insertions(+), 8 deletions(-)
-
-diff --git a/cmake/rocprofiler_options.cmake b/cmake/rocprofiler_options.cmake
-index a09af6c2c9..19e092df06 100644
---- a/cmake/rocprofiler_options.cmake
-+++ b/cmake/rocprofiler_options.cmake
-@@ -69,6 +69,8 @@ rocprofiler_add_option(ROCPROFILER_BUILD_YAML_CPP
-                        "Enable building yaml-cpp library internally" ON)
- rocprofiler_add_option(ROCPROFILER_BUILD_ELFIO
-                        "Enable building ELFIO library internally" ON)
-+rocprofiler_add_option(ROCPROFILER_BUILD_OTF2
-+                       "Enable building OTF2 library internally" ON)
- if(ROCPROFILER_BUILD_TESTS)
-     rocprofiler_add_option(
-         ROCPROFILER_BUILD_GTEST
-diff --git a/external/CMakeLists.txt b/external/CMakeLists.txt
-index a75229edf3..e1be3df85e 100644
---- a/external/CMakeLists.txt
-+++ b/external/CMakeLists.txt
-@@ -225,14 +225,15 @@ endif()
- #
- # OTF2
- #
--add_subdirectory(otf2)
--
--rocprofiler_checkout_git_submodule(
--    RECURSIVE
--    RELATIVE_PATH external/json
--    WORKING_DIRECTORY ${PROJECT_SOURCE_DIR}
--    REPO_URL https://github.com/nlohmann/json.git
--    REPO_BRANCH "develop")
-+if(ROCPROFILER_BUILD_OTF2)
-+    add_subdirectory(otf2)
-+else()
-+    find_package(PkgConfig REQUIRED)
-+    pkg_check_modules(OTF2 REQUIRED IMPORTED_TARGET otf2)
-+    add_library(otf2 INTERFACE)
-+    add_library(otf2::otf2 ALIAS otf2)
-+    target_link_libraries(otf2 INTERFACE PkgConfig::OTF2)
-+endif()
- 
- #
- # JSON
--- 
-2.55.0
-
diff --git a/pkgs/development/rocm-modules/10/rocprofiler-sdk/0004-fix-amd-comgr-resolution.patch b/pkgs/development/rocm-modules/10/rocprofiler-sdk/0004-fix-amd-comgr-resolution.patch
new file mode 100644
index 000000000000..8c0d723681a3
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/rocprofiler-sdk/0004-fix-amd-comgr-resolution.patch
@@ -0,0 +1,210 @@
+From 41f1abd7e0ca48c48245257e0a086d3b88bd6617 Mon Sep 17 00:00:00 2001
+From: Anund <anundm@gmail.com>
+Date: Sun, 11 Oct 2026 16:52:24 +1100
+Subject: [PATCH 4/9] fix amd-comgr resolution
+
+---
+ .../lib/att-tool/waitcnt/tests/CMakeLists.txt |  1 +
+ source/lib/python/utilities.cmake             |  3 ++-
+ .../counters/tests/CMakeLists.txt             |  3 +++
+ .../pc_sampling/parser/tests/CMakeLists.txt   | 24 ++++++++++++++-----
+ .../pc_sampling/tests/CMakeLists.txt          |  4 +++-
+ .../rocprofiler-sdk/spm/tests/CMakeLists.txt  |  1 +
+ .../lib/rocprofiler-sdk/tests/CMakeLists.txt  |  2 ++
+ .../thread_trace/tests/CMakeLists.txt         |  2 ++
+ 8 files changed, 32 insertions(+), 8 deletions(-)
+
+diff --git a/source/lib/att-tool/waitcnt/tests/CMakeLists.txt b/source/lib/att-tool/waitcnt/tests/CMakeLists.txt
+index 469387568cb..43713e42a9b 100644
+--- a/source/lib/att-tool/waitcnt/tests/CMakeLists.txt
++++ b/source/lib/att-tool/waitcnt/tests/CMakeLists.txt
+@@ -17,6 +17,7 @@ target_link_libraries(
+             rocprofiler-sdk::rocprofiler-sdk-common-library
+             rocprofiler-sdk::rocprofiler-sdk-abseil
+             rocprofiler-sdk::rocprofiler-sdk-static-library
++            rocprofiler-sdk::rocprofiler-sdk-amd-comgr
+             GTest::gtest
+             GTest::gtest_main)
+ 
+diff --git a/source/lib/python/utilities.cmake b/source/lib/python/utilities.cmake
+index 6f72556d00b..788a1f23050 100644
+--- a/source/lib/python/utilities.cmake
++++ b/source/lib/python/utilities.cmake
+@@ -214,7 +214,8 @@ function(rocprofiler_rocpd_python_bindings _VERSION)
+                 rocprofiler-sdk::rocprofiler-sdk-gotcha
+                 rocprofiler-sdk::rocprofiler-sdk-dw
+                 rocprofiler-sdk::rocprofiler-sdk-static-library
+-                rocprofiler-sdk::rocprofiler-sdk-rocpd-library)
++                rocprofiler-sdk::rocprofiler-sdk-rocpd-library
++                rocprofiler-sdk::rocprofiler-sdk-amd-comgr)
+ 
+     # if "Development" is specified instead of "Development.Module", we need to link to
+     # python libraries
+diff --git a/source/lib/rocprofiler-sdk/counters/tests/CMakeLists.txt b/source/lib/rocprofiler-sdk/counters/tests/CMakeLists.txt
+index 93972150b74..4b37807e29f 100644
+--- a/source/lib/rocprofiler-sdk/counters/tests/CMakeLists.txt
++++ b/source/lib/rocprofiler-sdk/counters/tests/CMakeLists.txt
+@@ -55,6 +55,7 @@ target_sources(
+ target_link_libraries(
+     counter_test_constants
+     PRIVATE rocprofiler-sdk::rocprofiler-sdk-common-library
++            rocprofiler-sdk::rocprofiler-sdk-amd-comgr
+             rocprofiler-sdk::rocprofiler-sdk-static-library
+             rocprofiler-sdk::rocprofiler-sdk-hip
+             rocprofiler-sdk::rocprofiler-sdk-hsa-runtime)
+@@ -77,6 +78,7 @@ target_link_libraries(
+             rocprofiler-sdk::rocprofiler-sdk-hsa-runtime
+             rocprofiler-sdk::rocprofiler-sdk-hip
+             rocprofiler-sdk::rocprofiler-sdk-common-library
++            rocprofiler-sdk::rocprofiler-sdk-amd-comgr
+             rocprofiler-sdk::rocprofiler-sdk-static-library
+             GTest::gtest
+             GTest::gtest_main)
+@@ -111,6 +113,7 @@ target_link_libraries(
+             rocprofiler-sdk::rocprofiler-sdk-hip
+             rocprofiler-sdk::rocprofiler-sdk-common-library
+             rocprofiler-sdk::rocprofiler-sdk-static-library
++            rocprofiler-sdk::rocprofiler-sdk-amd-comgr
+             GTest::gtest
+             GTest::gtest_main)
+ 
+diff --git a/source/lib/rocprofiler-sdk/pc_sampling/parser/tests/CMakeLists.txt b/source/lib/rocprofiler-sdk/pc_sampling/parser/tests/CMakeLists.txt
+index e0cb9802bc4..f5eaad9cfbc 100644
+--- a/source/lib/rocprofiler-sdk/pc_sampling/parser/tests/CMakeLists.txt
++++ b/source/lib/rocprofiler-sdk/pc_sampling/parser/tests/CMakeLists.txt
+@@ -33,7 +33,9 @@ target_include_directories(pcs_gfx9_test PRIVATE ${PCTEST_INCLUDE_DIR})
+ target_link_libraries(
+     pcs_gfx9_test
+     PRIVATE rocprofiler-sdk::rocprofiler-sdk-common-library
+-            rocprofiler-sdk::rocprofiler-sdk-static-library GTest::gtest
++            rocprofiler-sdk::rocprofiler-sdk-static-library
++            rocprofiler-sdk::rocprofiler-sdk-amd-comgr
++            GTest::gtest
+             GTest::gtest_main)
+ 
+ rocprofiler_add_unit_test(
+@@ -53,7 +55,9 @@ target_include_directories(pcs_id_test PRIVATE ${PCTEST_INCLUDE_DIR})
+ target_link_libraries(
+     pcs_id_test
+     PRIVATE rocprofiler-sdk::rocprofiler-sdk-common-library
+-            rocprofiler-sdk::rocprofiler-sdk-static-library GTest::gtest
++            rocprofiler-sdk::rocprofiler-sdk-static-library
++            rocprofiler-sdk::rocprofiler-sdk-amd-comgr
++            GTest::gtest
+             GTest::gtest_main)
+ 
+ rocprofiler_add_unit_test(
+@@ -75,7 +79,9 @@ target_include_directories(pcs_bench_test PRIVATE ${PCTEST_INCLUDE_DIR})
+ target_link_libraries(
+     pcs_bench_test
+     PRIVATE rocprofiler-sdk::rocprofiler-sdk-common-library
+-            rocprofiler-sdk::rocprofiler-sdk-static-library GTest::gtest
++            rocprofiler-sdk::rocprofiler-sdk-static-library
++            rocprofiler-sdk::rocprofiler-sdk-amd-comgr
++            GTest::gtest
+             GTest::gtest_main)
+ 
+ add_executable(pcs_thread_test)
+@@ -88,7 +94,9 @@ target_include_directories(pcs_thread_test PRIVATE ${PCTEST_INCLUDE_DIR})
+ target_link_libraries(
+     pcs_thread_test
+     PRIVATE rocprofiler-sdk::rocprofiler-sdk-common-library
+-            rocprofiler-sdk::rocprofiler-sdk-static-library GTest::gtest
++            rocprofiler-sdk::rocprofiler-sdk-static-library
++            rocprofiler-sdk::rocprofiler-sdk-amd-comgr
++            GTest::gtest
+             GTest::gtest_main)
+ 
+ rocprofiler_add_unit_test(
+@@ -109,7 +117,9 @@ target_include_directories(pcs_gfx12_test PRIVATE ${PCTEST_INCLUDE_DIR})
+ target_link_libraries(
+     pcs_gfx12_test
+     PRIVATE rocprofiler-sdk::rocprofiler-sdk-common-library
+-            rocprofiler-sdk::rocprofiler-sdk-static-library GTest::gtest
++            rocprofiler-sdk::rocprofiler-sdk-static-library
++            rocprofiler-sdk::rocprofiler-sdk-amd-comgr
++            GTest::gtest
+             GTest::gtest_main)
+ 
+ rocprofiler_add_unit_test(
+@@ -130,7 +140,9 @@ target_include_directories(pcs_gfx1250_test PRIVATE ${PCTEST_INCLUDE_DIR})
+ target_link_libraries(
+     pcs_gfx1250_test
+     PRIVATE rocprofiler-sdk::rocprofiler-sdk-common-library
+-            rocprofiler-sdk::rocprofiler-sdk-static-library GTest::gtest
++            rocprofiler-sdk::rocprofiler-sdk-static-library
++            rocprofiler-sdk::rocprofiler-sdk-amd-comgr
++            GTest::gtest
+             GTest::gtest_main)
+ 
+ rocprofiler_add_unit_test(
+diff --git a/source/lib/rocprofiler-sdk/pc_sampling/tests/CMakeLists.txt b/source/lib/rocprofiler-sdk/pc_sampling/tests/CMakeLists.txt
+index 63c87def723..9c9394b5ce9 100644
+--- a/source/lib/rocprofiler-sdk/pc_sampling/tests/CMakeLists.txt
++++ b/source/lib/rocprofiler-sdk/pc_sampling/tests/CMakeLists.txt
+@@ -19,7 +19,9 @@ target_sources(pcs-test PRIVATE ${ROCPROFILER_LIB_PC_SAMPLING_TEST_SOURCES}
+ target_link_libraries(
+     pcs-test
+     PRIVATE rocprofiler-sdk::rocprofiler-sdk-common-library
+-            rocprofiler-sdk::rocprofiler-sdk-static-library GTest::gtest
++            rocprofiler-sdk::rocprofiler-sdk-static-library
++            rocprofiler-sdk::rocprofiler-sdk-amd-comgr
++            GTest::gtest
+             GTest::gtest_main)
+ 
+ rocprofiler_add_unit_test(
+diff --git a/source/lib/rocprofiler-sdk/spm/tests/CMakeLists.txt b/source/lib/rocprofiler-sdk/spm/tests/CMakeLists.txt
+index bdd37b5dd8a..590588b25d7 100644
+--- a/source/lib/rocprofiler-sdk/spm/tests/CMakeLists.txt
++++ b/source/lib/rocprofiler-sdk/spm/tests/CMakeLists.txt
+@@ -28,6 +28,7 @@ target_link_libraries(
+             rocprofiler-sdk::rocprofiler-sdk-hip
+             rocprofiler-sdk::rocprofiler-sdk-common-library
+             rocprofiler-sdk::rocprofiler-sdk-static-library
++            rocprofiler-sdk::rocprofiler-sdk-amd-comgr
+             GTest::gtest
+             GTest::gtest_main)
+ 
+diff --git a/source/lib/rocprofiler-sdk/tests/CMakeLists.txt b/source/lib/rocprofiler-sdk/tests/CMakeLists.txt
+index c05b6486f48..79d4264332d 100644
+--- a/source/lib/rocprofiler-sdk/tests/CMakeLists.txt
++++ b/source/lib/rocprofiler-sdk/tests/CMakeLists.txt
+@@ -34,6 +34,7 @@ target_link_libraries(
+             rocprofiler-sdk::counter-test-constants
+             rocprofiler-sdk::rocprofiler-sdk-hsa-runtime
+             rocprofiler-sdk::rocprofiler-sdk-drm
++            rocprofiler-sdk::rocprofiler-sdk-amd-comgr
+             GTest::gtest
+             GTest::gtest_main)
+ 
+@@ -68,6 +69,7 @@ target_link_libraries(
+             rocprofiler-sdk::rocprofiler-sdk-hsa-runtime
+             rocprofiler-sdk::rocprofiler-sdk-drm
+             rocprofiler-sdk::rocprofiler-sdk-roctx-shared-library
++            rocprofiler-sdk::rocprofiler-sdk-amd-comgr
+             GTest::gtest
+             GTest::gtest_main)
+ set_target_properties(rocprofiler-sdk-lib-tests-shared PROPERTIES BUILD_RPATH
+diff --git a/source/lib/rocprofiler-sdk/thread_trace/tests/CMakeLists.txt b/source/lib/rocprofiler-sdk/thread_trace/tests/CMakeLists.txt
+index fb661db65ce..818eae92b73 100644
+--- a/source/lib/rocprofiler-sdk/thread_trace/tests/CMakeLists.txt
++++ b/source/lib/rocprofiler-sdk/thread_trace/tests/CMakeLists.txt
+@@ -16,6 +16,7 @@ target_link_libraries(
+             rocprofiler-sdk::rocprofiler-sdk-hsa-runtime
+             rocprofiler-sdk::rocprofiler-sdk-hip
+             rocprofiler-sdk::rocprofiler-sdk-common-library
++            rocprofiler-sdk::rocprofiler-sdk-amd-comgr
+             GTest::gtest
+             GTest::gtest_main
+             rocprofiler-sdk::counter-test-constants)
+@@ -47,6 +48,7 @@ target_link_libraries(
+             rocprofiler-sdk::rocprofiler-sdk-hsa-runtime
+             rocprofiler-sdk::rocprofiler-sdk-hip
+             rocprofiler-sdk::rocprofiler-sdk-common-library
++            rocprofiler-sdk::rocprofiler-sdk-amd-comgr
+             GTest::gtest
+             GTest::gtest_main
+             rocprofiler-sdk::counter-test-constants)
+-- 
+2.56.1
+
diff --git a/pkgs/development/rocm-modules/10/rocprofiler-sdk/0005-allow-using-system-json-dependency.patch b/pkgs/development/rocm-modules/10/rocprofiler-sdk/0005-allow-using-system-json-dependency.patch
deleted file mode 100644
index b6cb539682c4..000000000000
--- a/pkgs/development/rocm-modules/10/rocprofiler-sdk/0005-allow-using-system-json-dependency.patch
+++ /dev/null
@@ -1,54 +0,0 @@
-From 3c42b2a8491b44fa58940fcd44b45c64f1b43cf1 Mon Sep 17 00:00:00 2001
-From: Anund <anundm@gmail.com>
-Date: Sun, 11 Oct 2026 17:30:36 +1100
-Subject: [PATCH 5/8] allow using system json dependency
-
----
- cmake/rocprofiler_options.cmake |  2 ++
- external/CMakeLists.txt         | 17 +++++++++++++++++
- 2 files changed, 19 insertions(+)
-
-diff --git a/cmake/rocprofiler_options.cmake b/cmake/rocprofiler_options.cmake
-index 19e092df06..b7a7a6cbdd 100644
---- a/cmake/rocprofiler_options.cmake
-+++ b/cmake/rocprofiler_options.cmake
-@@ -71,6 +71,8 @@ rocprofiler_add_option(ROCPROFILER_BUILD_ELFIO
-                        "Enable building ELFIO library internally" ON)
- rocprofiler_add_option(ROCPROFILER_BUILD_OTF2
-                        "Enable building OTF2 library internally" ON)
-+rocprofiler_add_option(ROCPROFILER_BUILD_JSON
-+                       "Enable building JSON library internally" ON)
- if(ROCPROFILER_BUILD_TESTS)
-     rocprofiler_add_option(
-         ROCPROFILER_BUILD_GTEST
-diff --git a/external/CMakeLists.txt b/external/CMakeLists.txt
-index e1be3df85e..a282232f22 100644
---- a/external/CMakeLists.txt
-+++ b/external/CMakeLists.txt
-@@ -243,6 +243,23 @@ target_include_directories(
-     rocprofiler-sdk-json SYSTEM
-     INTERFACE $<BUILD_INTERFACE:${PROJECT_SOURCE_DIR}/external/json/include>)
- 
-+if(ROCPROFILER_BUILD_JSON)
-+    rocprofiler_checkout_git_submodule(
-+        RECURSIVE
-+        RELATIVE_PATH external/json
-+        WORKING_DIRECTORY ${PROJECT_SOURCE_DIR}
-+        REPO_URL https://github.com/nlohmann/json.git
-+        REPO_BRANCH "develop")
-+
-+    add_subdirectory(json)
-+    target_include_directories(
-+        rocprofiler-sdk-json SYSTEM
-+        INTERFACE $<BUILD_INTERFACE:${PROJECT_SOURCE_DIR}/external/json/include>)
-+else()
-+    find_package(nlohmann_json REQUIRED GLOBAL)
-+    target_link_libraries(rocprofiler-sdk-json INTERFACE nlohmann_json::nlohmann_json)
-+endif()
-+
- #
- # SQLite3
- #
--- 
-2.55.0
-
diff --git a/pkgs/development/rocm-modules/10/rocprofiler-sdk/0005-break-init-deadlock.patch b/pkgs/development/rocm-modules/10/rocprofiler-sdk/0005-break-init-deadlock.patch
new file mode 100644
index 000000000000..7e716b6dea38
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/rocprofiler-sdk/0005-break-init-deadlock.patch
@@ -0,0 +1,31 @@
+From 89142034ec40023e660ed88b8fc010589cf52a0b Mon Sep 17 00:00:00 2001
+From: Anund <anundm@gmail.com>
+Date: Sun, 29 Nov 2026 21:13:13 +1100
+Subject: [PATCH 5/9] break init deadlock
+
+---
+ source/lib/rocprofiler-sdk/ompt.cpp | 8 +++++++-
+ 1 file changed, 7 insertions(+), 1 deletion(-)
+
+diff --git a/source/lib/rocprofiler-sdk/ompt.cpp b/source/lib/rocprofiler-sdk/ompt.cpp
+index bbabe7b2748..98a8f7be80d 100644
+--- a/source/lib/rocprofiler-sdk/ompt.cpp
++++ b/source/lib/rocprofiler-sdk/ompt.cpp
+@@ -266,7 +266,13 @@ ompt_start_tool_result_t*
+ ompt_start_tool(unsigned int omp_version, const char* runtime_version)
+ {
+     ::rocprofiler::registration::init_logging();
+-    ::rocprofiler::registration::initialize();
++    if(::rocprofiler::registration::get_init_status() <= 0)
++    {
++        ROCP_WARNING << "rocprofiler-sdk OMPT support is not enabled because the OpenMP runtime "
++                        "initialized before rocprofiler-sdk. Initialize rocprofiler-sdk before "
++                        "the first OpenMP call to enable OMPT.";
++        return nullptr;
++    }
+     return rocprofiler_ompt_start_tool(omp_version, runtime_version);
+ }
+ }
+-- 
+2.56.1
+
diff --git a/pkgs/development/rocm-modules/10/rocprofiler-sdk/0006-fix-amd-comgr-resolution.patch b/pkgs/development/rocm-modules/10/rocprofiler-sdk/0006-fix-amd-comgr-resolution.patch
deleted file mode 100644
index 03103ec73461..000000000000
--- a/pkgs/development/rocm-modules/10/rocprofiler-sdk/0006-fix-amd-comgr-resolution.patch
+++ /dev/null
@@ -1,154 +0,0 @@
-From 9977c287e106d9c494546212a3544e238363e219 Mon Sep 17 00:00:00 2001
-From: Anund <anundm@gmail.com>
-Date: Sun, 11 Oct 2026 16:52:24 +1100
-Subject: [PATCH 6/8] fix amd-comgr resolution
-
----
- .../lib/att-tool/waitcnt/tests/CMakeLists.txt |  1 +
- source/lib/python/utilities.cmake             |  3 ++-
- .../counters/tests/CMakeLists.txt             |  2 ++
- .../pc_sampling/parser/tests/CMakeLists.txt   | 20 ++++++++++++++-----
- .../lib/rocprofiler-sdk/tests/CMakeLists.txt  |  2 ++
- .../thread_trace/tests/CMakeLists.txt         |  1 +
- 6 files changed, 23 insertions(+), 6 deletions(-)
-
-diff --git a/source/lib/att-tool/waitcnt/tests/CMakeLists.txt b/source/lib/att-tool/waitcnt/tests/CMakeLists.txt
-index 8a13e80cbe..48b3debc93 100644
---- a/source/lib/att-tool/waitcnt/tests/CMakeLists.txt
-+++ b/source/lib/att-tool/waitcnt/tests/CMakeLists.txt
-@@ -10,6 +10,7 @@ target_link_libraries(
-             rocprofiler-sdk::rocprofiler-sdk-common-library
-             rocprofiler-sdk::rocprofiler-sdk-glog
-             rocprofiler-sdk::rocprofiler-sdk-static-library
-+            rocprofiler-sdk::rocprofiler-sdk-amd-comgr
-             GTest::gtest
-             GTest::gtest_main)
- target_sources(att-decoder-waitcnt-test PRIVATE att_decoder_waitcnt_test.cpp)
-diff --git a/source/lib/python/utilities.cmake b/source/lib/python/utilities.cmake
-index 1bc9171a3e..21bc9cfb3d 100644
---- a/source/lib/python/utilities.cmake
-+++ b/source/lib/python/utilities.cmake
-@@ -209,7 +209,8 @@ function(rocprofiler_rocpd_python_bindings _VERSION)
-                 rocprofiler-sdk::rocprofiler-sdk-gotcha
-                 rocprofiler-sdk::rocprofiler-sdk-dw
-                 rocprofiler-sdk::rocprofiler-sdk-static-library
--                rocprofiler-sdk::rocprofiler-sdk-rocpd-library)
-+                rocprofiler-sdk::rocprofiler-sdk-rocpd-library
-+                rocprofiler-sdk::rocprofiler-sdk-amd-comgr)
- 
-     # if "Development" is specified instead of "Development.Module", we need to link to
-     # python libraries
-diff --git a/source/lib/rocprofiler-sdk/counters/tests/CMakeLists.txt b/source/lib/rocprofiler-sdk/counters/tests/CMakeLists.txt
-index 5e0d73e0f0..38251a7acc 100644
---- a/source/lib/rocprofiler-sdk/counters/tests/CMakeLists.txt
-+++ b/source/lib/rocprofiler-sdk/counters/tests/CMakeLists.txt
-@@ -51,6 +51,7 @@ target_sources(
- target_link_libraries(
-     counter_test_constants
-     PRIVATE rocprofiler-sdk::rocprofiler-sdk-common-library
-+            rocprofiler-sdk::rocprofiler-sdk-amd-comgr
-             rocprofiler-sdk::rocprofiler-sdk-static-library
-             rocprofiler-sdk::rocprofiler-sdk-hip
-             rocprofiler-sdk::rocprofiler-sdk-hsa-runtime)
-@@ -73,6 +74,7 @@ target_link_libraries(
-             rocprofiler-sdk::rocprofiler-sdk-hsa-runtime
-             rocprofiler-sdk::rocprofiler-sdk-hip
-             rocprofiler-sdk::rocprofiler-sdk-common-library
-+            rocprofiler-sdk::rocprofiler-sdk-amd-comgr
-             rocprofiler-sdk::rocprofiler-sdk-static-library
-             GTest::gtest
-             GTest::gtest_main)
-diff --git a/source/lib/rocprofiler-sdk/pc_sampling/parser/tests/CMakeLists.txt b/source/lib/rocprofiler-sdk/pc_sampling/parser/tests/CMakeLists.txt
-index 1c512054d6..3bb64572e1 100644
---- a/source/lib/rocprofiler-sdk/pc_sampling/parser/tests/CMakeLists.txt
-+++ b/source/lib/rocprofiler-sdk/pc_sampling/parser/tests/CMakeLists.txt
-@@ -30,7 +30,9 @@ target_include_directories(pcs_gfx9_test PRIVATE ${PCTEST_INCLUDE_DIR})
- target_link_libraries(
-     pcs_gfx9_test
-     PRIVATE rocprofiler-sdk::rocprofiler-sdk-common-library
--            rocprofiler-sdk::rocprofiler-sdk-static-library GTest::gtest
-+            rocprofiler-sdk::rocprofiler-sdk-amd-comgr
-+            rocprofiler-sdk::rocprofiler-sdk-static-library
-+            GTest::gtest
-             GTest::gtest_main)
- 
- gtest_add_tests(
-@@ -52,7 +54,9 @@ target_include_directories(pcs_id_test PRIVATE ${PCTEST_INCLUDE_DIR})
- target_link_libraries(
-     pcs_id_test
-     PRIVATE rocprofiler-sdk::rocprofiler-sdk-common-library
--            rocprofiler-sdk::rocprofiler-sdk-static-library GTest::gtest
-+            rocprofiler-sdk::rocprofiler-sdk-amd-comgr
-+            rocprofiler-sdk::rocprofiler-sdk-static-library
-+            GTest::gtest
-             GTest::gtest_main)
- 
- gtest_add_tests(
-@@ -75,7 +79,9 @@ target_include_directories(pcs_bench_test PRIVATE ${PCTEST_INCLUDE_DIR})
- target_link_libraries(
-     pcs_bench_test
-     PRIVATE rocprofiler-sdk::rocprofiler-sdk-common-library
--            rocprofiler-sdk::rocprofiler-sdk-static-library GTest::gtest
-+            rocprofiler-sdk::rocprofiler-sdk-amd-comgr
-+            rocprofiler-sdk::rocprofiler-sdk-static-library
-+            GTest::gtest
-             GTest::gtest_main)
- 
- add_executable(pcs_thread_test)
-@@ -88,7 +94,9 @@ target_include_directories(pcs_thread_test PRIVATE ${PCTEST_INCLUDE_DIR})
- target_link_libraries(
-     pcs_thread_test
-     PRIVATE rocprofiler-sdk::rocprofiler-sdk-common-library
--            rocprofiler-sdk::rocprofiler-sdk-static-library GTest::gtest
-+            rocprofiler-sdk::rocprofiler-sdk-amd-comgr
-+            rocprofiler-sdk::rocprofiler-sdk-static-library
-+            GTest::gtest
-             GTest::gtest_main)
- 
- gtest_add_tests(
-@@ -111,7 +119,9 @@ target_include_directories(pcs_gfx12_test PRIVATE ${PCTEST_INCLUDE_DIR})
- target_link_libraries(
-     pcs_gfx12_test
-     PRIVATE rocprofiler-sdk::rocprofiler-sdk-common-library
--            rocprofiler-sdk::rocprofiler-sdk-static-library GTest::gtest
-+            rocprofiler-sdk::rocprofiler-sdk-amd-comgr
-+            rocprofiler-sdk::rocprofiler-sdk-static-library
-+            GTest::gtest
-             GTest::gtest_main)
- 
- gtest_add_tests(
-diff --git a/source/lib/rocprofiler-sdk/tests/CMakeLists.txt b/source/lib/rocprofiler-sdk/tests/CMakeLists.txt
-index d71aa7c297..70dfe3376d 100644
---- a/source/lib/rocprofiler-sdk/tests/CMakeLists.txt
-+++ b/source/lib/rocprofiler-sdk/tests/CMakeLists.txt
-@@ -28,6 +28,7 @@ target_sources(rocprofiler-sdk-lib-tests PRIVATE ${rocprofiler_lib_sources}
- target_link_libraries(
-     rocprofiler-sdk-lib-tests
-     PRIVATE rocprofiler-sdk::rocprofiler-sdk-static-library
-+            rocprofiler-sdk::rocprofiler-sdk-amd-comgr
-             rocprofiler-sdk::rocprofiler-sdk-common-library
-             rocprofiler-sdk::counter-test-constants
-             rocprofiler-sdk::rocprofiler-sdk-hsa-runtime
-@@ -59,6 +60,7 @@ target_sources(rocprofiler-sdk-lib-tests-shared PRIVATE ${rocprofiler_shared_lib
- target_link_libraries(
-     rocprofiler-sdk-lib-tests-shared
-     PRIVATE rocprofiler-sdk::rocprofiler-sdk-shared-library
-+            rocprofiler-sdk::rocprofiler-sdk-amd-comgr
-             rocprofiler-sdk::rocprofiler-sdk-common-library
-             rocprofiler-sdk::rocprofiler-sdk-hsa-runtime
-             rocprofiler-sdk::rocprofiler-sdk-drm
-diff --git a/source/lib/rocprofiler-sdk/thread_trace/tests/CMakeLists.txt b/source/lib/rocprofiler-sdk/thread_trace/tests/CMakeLists.txt
-index 62acae39fb..7e867ba0a7 100644
---- a/source/lib/rocprofiler-sdk/thread_trace/tests/CMakeLists.txt
-+++ b/source/lib/rocprofiler-sdk/thread_trace/tests/CMakeLists.txt
-@@ -14,6 +14,7 @@ target_link_libraries(
-             rocprofiler-sdk::rocprofiler-sdk-glog
-             rocprofiler-sdk::rocprofiler-sdk-hsa-runtime
-             rocprofiler-sdk::rocprofiler-sdk-hip
-+            rocprofiler-sdk::rocprofiler-sdk-amd-comgr
-             rocprofiler-sdk::rocprofiler-sdk-common-library
-             GTest::gtest
-             GTest::gtest_main
--- 
-2.55.0
-
diff --git a/pkgs/development/rocm-modules/10/rocprofiler-sdk/0006-fix-libdrm-and-sqlite-cmake-references.patch b/pkgs/development/rocm-modules/10/rocprofiler-sdk/0006-fix-libdrm-and-sqlite-cmake-references.patch
new file mode 100644
index 000000000000..f21424e500a2
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/rocprofiler-sdk/0006-fix-libdrm-and-sqlite-cmake-references.patch
@@ -0,0 +1,71 @@
+From 80c9ac03a460cc7c4c99b9ae1a1d2a79617db21f Mon Sep 17 00:00:00 2001
+From: Anund <anundm@gmail.com>
+Date: Thu, 3 Dec 2026 12:06:50 +1100
+Subject: [PATCH 6/9] fix libdrm and sqlite cmake references
+
+---
+ cmake/rocprofiler_config_interfaces.cmake | 4 ++++
+ cmake/rocprofiler_interfaces.cmake        | 6 ++++++
+ external/CMakeLists.txt                   | 4 ++++
+ 3 files changed, 14 insertions(+)
+
+diff --git a/cmake/rocprofiler_config_interfaces.cmake b/cmake/rocprofiler_config_interfaces.cmake
+index ac268515f4c..d41aaf0382e 100644
+--- a/cmake/rocprofiler_config_interfaces.cmake
++++ b/cmake/rocprofiler_config_interfaces.cmake
+@@ -271,6 +271,8 @@ if(PkgConfig_FOUND)
+ 
+     target_include_directories(rocprofiler-sdk-drm SYSTEM
+                                INTERFACE ${DRM_INCLUDE_DIRS} ${DRM_AMDGPU_INCLUDE_DIRS})
++    rocprofiler_config_nolink_target(rocprofiler-sdk-drm-nolink PkgConfig::DRM
++                                                                PkgConfig::DRM_AMDGPU)
+     target_link_libraries(rocprofiler-sdk-drm INTERFACE PkgConfig::DRM
+                                                         PkgConfig::DRM_AMDGPU)
+ else()
+@@ -304,6 +306,8 @@ else()
+ 
+     target_include_directories(rocprofiler-sdk-drm SYSTEM
+                                INTERFACE ${drm_INCLUDE_DIR} ${xf86drm_INCLUDE_DIR})
++    target_include_directories(rocprofiler-sdk-drm-nolink SYSTEM
++                               INTERFACE ${drm_INCLUDE_DIR} ${xf86drm_INCLUDE_DIR})
+     target_link_libraries(rocprofiler-sdk-drm INTERFACE ${drm_LIBRARY}
+                                                         ${drm_amdgpu_LIBRARY})
+ endif()
+diff --git a/cmake/rocprofiler_interfaces.cmake b/cmake/rocprofiler_interfaces.cmake
+index 94fa8da8391..0c7e977a3e9 100644
+--- a/cmake/rocprofiler_interfaces.cmake
++++ b/cmake/rocprofiler_interfaces.cmake
+@@ -85,6 +85,12 @@ rocprofiler_add_interface_library(rocprofiler-sdk-aqlprofile-external
+ rocprofiler_add_interface_library(rocprofiler-sdk-hsakmt
+                                   "HSAKMT library for AMD KFD support" INTERNAL)
+ rocprofiler_add_interface_library(rocprofiler-sdk-drm "drm (amdgpu) library" INTERNAL)
++rocprofiler_add_nolink_interface_library(
++                                  rocprofiler-sdk-sqlite3-nolink
++                                  "SQLite3 headers without linking to SQLite3 library" IMPORTED)
++rocprofiler_add_nolink_interface_library(
++                                  rocprofiler-sdk-drm-nolink "libdrm headers without linking to libdrm libraries"
++                                  IMPORTED)
+ 
+ #
+ # "nolink" interface targets emulate another interface target but do not link to the
+diff --git a/external/CMakeLists.txt b/external/CMakeLists.txt
+index 58dc1326e73..f13436f7a9a 100644
+--- a/external/CMakeLists.txt
++++ b/external/CMakeLists.txt
+@@ -308,9 +308,13 @@ if(ROCPROFILER_BUILD_SQLITE3)
+         INTERFACE $<BUILD_INTERFACE:${PROJECT_BINARY_DIR}/external/sqlite/install/include>
+         )
+     add_dependencies(rocprofiler-sdk-sqlite3 rocprofiler-sdk-sqlite-build)
++    target_include_directories(
++        rocprofiler-sdk-sqlite3-nolink SYSTEM
++        INTERFACE $<BUILD_INTERFACE:${PROJECT_BINARY_DIR}/external/sqlite/install/include>)
+ else()
+     find_package(SQLite3 REQUIRED)
+     target_link_libraries(rocprofiler-sdk-sqlite3 INTERFACE SQLite::SQLite3)
++    rocprofiler_config_nolink_target(rocprofiler-sdk-sqlite3-nolink SQLite::SQLite3)
+ endif()
+ 
+ #
+-- 
+2.56.1
+
diff --git a/pkgs/development/rocm-modules/10/rocprofiler-sdk/0007-fix-gtest-wiring.patch b/pkgs/development/rocm-modules/10/rocprofiler-sdk/0007-fix-gtest-wiring.patch
new file mode 100644
index 000000000000..e49847e0e9b0
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/rocprofiler-sdk/0007-fix-gtest-wiring.patch
@@ -0,0 +1,38 @@
+From b268d67f0297d595756b09b8c7283a7ae450959c Mon Sep 17 00:00:00 2001
+From: Anund <anundm@gmail.com>
+Date: Sun, 6 Dec 2026 13:56:10 +1100
+Subject: [PATCH 7/9] fix gtest wiring
+
+---
+ external/CMakeLists.txt                | 2 +-
+ source/lib/tests/common/CMakeLists.txt | 1 +
+ 2 files changed, 2 insertions(+), 1 deletion(-)
+
+diff --git a/external/CMakeLists.txt b/external/CMakeLists.txt
+index f13436f7a9a..0dd2c3c0280 100644
+--- a/external/CMakeLists.txt
++++ b/external/CMakeLists.txt
+@@ -65,7 +65,7 @@ if(ROCPROFILER_BUILD_TESTS)
+         mark_as_advanced(BUILD_GMOCK)
+         mark_as_advanced(GTEST_HAS_ABSL)
+     else()
+-        find_package(GTest REQUIRED)
++        find_package(GTest REQUIRED GLOBAL)
+         target_link_libraries(rocprofiler-sdk-gtest INTERFACE GTest::gtest)
+     endif()
+ endif()
+diff --git a/source/lib/tests/common/CMakeLists.txt b/source/lib/tests/common/CMakeLists.txt
+index c597efd3245..deef16f268f 100644
+--- a/source/lib/tests/common/CMakeLists.txt
++++ b/source/lib/tests/common/CMakeLists.txt
+@@ -23,6 +23,7 @@ target_link_libraries(
+             rocprofiler-sdk::rocprofiler-sdk-common-library
+             rocprofiler-sdk::rocprofiler-sdk-output-library
+             rocprofiler-sdk::rocprofiler-sdk-cereal
++            rocprofiler-sdk::rocprofiler-sdk-gtest
+             GTest::gtest
+             GTest::gtest_main)
+ 
+-- 
+2.56.1
+
diff --git a/pkgs/development/rocm-modules/10/rocprofiler-sdk/0007-fix-missing-includes-and-api-changes-with-fmt-v12.2..patch b/pkgs/development/rocm-modules/10/rocprofiler-sdk/0007-fix-missing-includes-and-api-changes-with-fmt-v12.2..patch
deleted file mode 100644
index 970e2a89b67d..000000000000
--- a/pkgs/development/rocm-modules/10/rocprofiler-sdk/0007-fix-missing-includes-and-api-changes-with-fmt-v12.2..patch
+++ /dev/null
@@ -1,260 +0,0 @@
-From eb68d5d6dcdb085dc3d8d18576fee7cf998f6512 Mon Sep 17 00:00:00 2001
-From: Anund <anundm@gmail.com>
-Date: Sun, 11 Oct 2026 16:59:59 +1100
-Subject: [PATCH 7/8] fix missing includes and api changes with fmt v12.2.0
-
----
- source/lib/common/logging.cpp                                 | 1 +
- source/lib/output/generateRocpd.cpp                           | 1 +
- source/lib/output/generateStats.cpp                           | 1 +
- source/lib/output/metadata.cpp                                | 1 -
- source/lib/output/metadata.hpp                                | 2 +-
- source/lib/output/sql/common.hpp                              | 1 +
- source/lib/python/rocpd/libpyrocpd.cpp                        | 1 +
- source/lib/python/rocpd/source/serialization/sql.cpp          | 3 +++
- source/lib/python/rocpd/source/sql_generator.hpp              | 3 +++
- source/lib/rocprofiler-sdk-tool/tool.cpp                      | 3 ++-
- source/lib/rocprofiler-sdk/counters/tests/device_counting.cpp | 1 +
- source/lib/rocprofiler-sdk/counters/tests/dimension.cpp       | 1 +
- source/lib/rocprofiler-sdk/hip/details/format.hpp             | 4 ++--
- source/lib/rocprofiler-sdk/hsa/aql_packet.cpp                 | 2 +-
- source/lib/rocprofiler-sdk/hsa/details/fmt.hpp                | 3 +++
- source/lib/rocprofiler-sdk/ompt.cpp                           | 2 +-
- .../pc_sampling/parser/pc_record_interface.cpp                | 2 ++
- source/lib/tests/common/parse.cpp                             | 1 +
- 18 files changed, 26 insertions(+), 7 deletions(-)
-
-diff --git a/source/lib/common/logging.cpp b/source/lib/common/logging.cpp
-index 6c07322b06..24aecbc23d 100644
---- a/source/lib/common/logging.cpp
-+++ b/source/lib/common/logging.cpp
-@@ -25,6 +25,7 @@
- #include "lib/common/filesystem.hpp"
- 
- #include <fmt/format.h>
-+#include <fmt/ranges.h>
- #include <glog/logging.h>
- #include <glog/vlog_is_on.h>
- 
-diff --git a/source/lib/output/generateRocpd.cpp b/source/lib/output/generateRocpd.cpp
-index 564a9bd45f..65d9a5d7cf 100644
---- a/source/lib/output/generateRocpd.cpp
-+++ b/source/lib/output/generateRocpd.cpp
-@@ -56,6 +56,7 @@
- #include <rocprofiler-sdk-rocpd/types.h>
- 
- #include <fmt/format.h>
-+#include <fmt/ranges.h>
- #include <sqlite3.h>
- #include <unistd.h>
- 
-diff --git a/source/lib/output/generateStats.cpp b/source/lib/output/generateStats.cpp
-index 22c1a7f425..3860be129b 100644
---- a/source/lib/output/generateStats.cpp
-+++ b/source/lib/output/generateStats.cpp
-@@ -33,6 +33,7 @@
- #include <rocprofiler-sdk/marker/api_id.h>
- 
- #include <fmt/format.h>
-+#include <fmt/ranges.h>
- 
- #include <unistd.h>
- #include <cstdint>
-diff --git a/source/lib/output/metadata.cpp b/source/lib/output/metadata.cpp
-index abe9e00b50..f68d46de5b 100644
---- a/source/lib/output/metadata.cpp
-+++ b/source/lib/output/metadata.cpp
-@@ -41,7 +41,6 @@
- #include <rocprofiler-sdk/rocprofiler.h>
- #include <rocprofiler-sdk/cxx/details/tokenize.hpp>
- 
--#include <fmt/core.h>
- #include <fmt/format.h>
- 
- #include <dlfcn.h>
-diff --git a/source/lib/output/metadata.hpp b/source/lib/output/metadata.hpp
-index 069401f962..a283896f29 100644
---- a/source/lib/output/metadata.hpp
-+++ b/source/lib/output/metadata.hpp
-@@ -45,7 +45,7 @@
- #include <rocprofiler-sdk/cxx/name_info.hpp>
- #include <rocprofiler-sdk/cxx/operators.hpp>
- 
--#include <fmt/core.h>
-+#include <fmt/format.h>
- 
- #include <cstdint>
- #include <map>
-diff --git a/source/lib/output/sql/common.hpp b/source/lib/output/sql/common.hpp
-index 40fb8df9a8..97f96e06c4 100644
---- a/source/lib/output/sql/common.hpp
-+++ b/source/lib/output/sql/common.hpp
-@@ -29,6 +29,7 @@
- #include "lib/common/units.hpp"
- 
- #include <fmt/format.h>
-+#include <fmt/ranges.h>
- #include <sqlite3.h>
- 
- #include <chrono>
-diff --git a/source/lib/python/rocpd/libpyrocpd.cpp b/source/lib/python/rocpd/libpyrocpd.cpp
-index 009afd694b..8ad4eb3458 100644
---- a/source/lib/python/rocpd/libpyrocpd.cpp
-+++ b/source/lib/python/rocpd/libpyrocpd.cpp
-@@ -55,6 +55,7 @@
- #include <rocprofiler-sdk-rocpd/sql.h>
- 
- #include <fmt/format.h>
-+#include <fmt/ranges.h>
- #include <gotcha/gotcha.h>
- #include <pybind11/detail/common.h>
- #include <pybind11/pybind11.h>
-diff --git a/source/lib/python/rocpd/source/serialization/sql.cpp b/source/lib/python/rocpd/source/serialization/sql.cpp
-index d10e878be5..9192abc45b 100644
---- a/source/lib/python/rocpd/source/serialization/sql.cpp
-+++ b/source/lib/python/rocpd/source/serialization/sql.cpp
-@@ -23,6 +23,9 @@
- #include "lib/python/rocpd/source/serialization/sql.hpp"
- #include "lib/output/sql/common.hpp"
- 
-+#include <fmt/format.h>
-+#include <fmt/ranges.h>
-+
- namespace cereal
- {
- SQLite3InputArchive::SQLite3InputArchive(sqlite3*         conn,
-diff --git a/source/lib/python/rocpd/source/sql_generator.hpp b/source/lib/python/rocpd/source/sql_generator.hpp
-index 6284857afb..881ad23a72 100644
---- a/source/lib/python/rocpd/source/sql_generator.hpp
-+++ b/source/lib/python/rocpd/source/sql_generator.hpp
-@@ -38,6 +38,9 @@
- #include <string_view>
- #include <type_traits>
- 
-+#include <fmt/format.h>
-+#include <fmt/ranges.h>
-+
- namespace rocpd
- {
- namespace tool = ::rocprofiler::tool;
-diff --git a/source/lib/rocprofiler-sdk-tool/tool.cpp b/source/lib/rocprofiler-sdk-tool/tool.cpp
-index 7b03fa3eb8..6ddb2274e5 100644
---- a/source/lib/rocprofiler-sdk-tool/tool.cpp
-+++ b/source/lib/rocprofiler-sdk-tool/tool.cpp
-@@ -78,7 +78,8 @@
- #include <rocprofiler-sdk/cxx/hash.hpp>
- #include <rocprofiler-sdk/cxx/operators.hpp>
- 
--#include <fmt/core.h>
-+#include <fmt/format.h>
-+#include <fmt/ranges.h>
- 
- #include <time.h>
- #include <unistd.h>
-diff --git a/source/lib/rocprofiler-sdk/counters/tests/device_counting.cpp b/source/lib/rocprofiler-sdk/counters/tests/device_counting.cpp
-index 9587b219f3..d82a6ec40b 100644
---- a/source/lib/rocprofiler-sdk/counters/tests/device_counting.cpp
-+++ b/source/lib/rocprofiler-sdk/counters/tests/device_counting.cpp
-@@ -39,6 +39,7 @@
- #include <rocprofiler-sdk/rocprofiler.h>
- 
- #include <fmt/core.h>
-+#include <fmt/ranges.h>
- #include <gtest/gtest.h>
- #include <hsa/hsa.h>
- #include <hsa/hsa_api_trace.h>
-diff --git a/source/lib/rocprofiler-sdk/counters/tests/dimension.cpp b/source/lib/rocprofiler-sdk/counters/tests/dimension.cpp
-index 387c167bd0..22fcda9bf7 100644
---- a/source/lib/rocprofiler-sdk/counters/tests/dimension.cpp
-+++ b/source/lib/rocprofiler-sdk/counters/tests/dimension.cpp
-@@ -39,6 +39,7 @@
- #include <rocprofiler-sdk/rocprofiler.h>
- 
- #include <fmt/core.h>
-+#include <fmt/ranges.h>
- #include <gtest/gtest.h>
- #include <hsa/hsa.h>
- #include <hsa/hsa_api_trace.h>
-diff --git a/source/lib/rocprofiler-sdk/hip/details/format.hpp b/source/lib/rocprofiler-sdk/hip/details/format.hpp
-index f65cf016a6..46f734d65d 100644
---- a/source/lib/rocprofiler-sdk/hip/details/format.hpp
-+++ b/source/lib/rocprofiler-sdk/hip/details/format.hpp
-@@ -31,8 +31,8 @@
- #include <hip/hip_deprecated.h>
- #include <hip/hip_version.h>
- 
--#include "fmt/core.h"
--#include "fmt/ranges.h"
-+#include <fmt/core.h>
-+#include <fmt/ranges.h>
- 
- #define ROCP_SDK_HIP_FORMATTER(TYPE, ...)                                                          \
-     template <>                                                                                    \
-diff --git a/source/lib/rocprofiler-sdk/hsa/aql_packet.cpp b/source/lib/rocprofiler-sdk/hsa/aql_packet.cpp
-index f1c0c3a56e..389a182e9d 100644
---- a/source/lib/rocprofiler-sdk/hsa/aql_packet.cpp
-+++ b/source/lib/rocprofiler-sdk/hsa/aql_packet.cpp
-@@ -21,7 +21,7 @@
- // THE SOFTWARE.
- 
- #include "lib/rocprofiler-sdk/hsa/aql_packet.hpp"
--#include <fmt/core.h>
-+#include <fmt/format.h>
- #include <cstdlib>
- #include <iostream>
- #include "lib/common/logging.hpp"
-diff --git a/source/lib/rocprofiler-sdk/hsa/details/fmt.hpp b/source/lib/rocprofiler-sdk/hsa/details/fmt.hpp
-index c136a2739c..f0d7d9e94f 100644
---- a/source/lib/rocprofiler-sdk/hsa/details/fmt.hpp
-+++ b/source/lib/rocprofiler-sdk/hsa/details/fmt.hpp
-@@ -22,6 +22,9 @@
- 
- #include "lib/rocprofiler-sdk/hsa/queue.hpp"
- 
-+#include <fmt/format.h>
-+#include <fmt/ranges.h>
-+
- namespace fmt
- {
- template <>
-diff --git a/source/lib/rocprofiler-sdk/ompt.cpp b/source/lib/rocprofiler-sdk/ompt.cpp
-index a9ccc571c8..0d7166465a 100644
---- a/source/lib/rocprofiler-sdk/ompt.cpp
-+++ b/source/lib/rocprofiler-sdk/ompt.cpp
-@@ -31,7 +31,7 @@
- #include <rocprofiler-sdk/ompt/api_args.h>
- #include <rocprofiler-sdk/ompt/omp-tools.h>
- 
--#include <fmt/core.h>
-+#include <fmt/format.h>
- #include <cstdint>
- #include <iostream>
- 
-diff --git a/source/lib/rocprofiler-sdk/pc_sampling/parser/pc_record_interface.cpp b/source/lib/rocprofiler-sdk/pc_sampling/parser/pc_record_interface.cpp
-index 8d418df50e..a4163529c1 100644
---- a/source/lib/rocprofiler-sdk/pc_sampling/parser/pc_record_interface.cpp
-+++ b/source/lib/rocprofiler-sdk/pc_sampling/parser/pc_record_interface.cpp
-@@ -24,6 +24,8 @@
- 
- #include "lib/common/utility.hpp"
- 
-+#include <fmt/format.h>
-+
- template <>
- uint64_t
- PCSamplingParserContext::alloc<rocprofiler_pc_sampling_record_host_trap_v0_t>(
-diff --git a/source/lib/tests/common/parse.cpp b/source/lib/tests/common/parse.cpp
-index 5e3b63c85f..ccfc0912bc 100644
---- a/source/lib/tests/common/parse.cpp
-+++ b/source/lib/tests/common/parse.cpp
-@@ -23,6 +23,7 @@
- #include <rocprofiler-sdk/cxx/details/tokenize.hpp>
- 
- #include <fmt/format.h>
-+#include <fmt/ranges.h>
- #include <gtest/gtest.h>
- 
- #include <cstddef>
--- 
-2.55.0
-
diff --git a/pkgs/development/rocm-modules/10/rocprofiler-sdk/0008-fix-compilation-errors-from-missing-includes.patch b/pkgs/development/rocm-modules/10/rocprofiler-sdk/0008-fix-compilation-errors-from-missing-includes.patch
deleted file mode 100644
index ab694273ab2c..000000000000
--- a/pkgs/development/rocm-modules/10/rocprofiler-sdk/0008-fix-compilation-errors-from-missing-includes.patch
+++ /dev/null
@@ -1,93 +0,0 @@
-From 3346d7d75513445c19f04a9e972216522752e469 Mon Sep 17 00:00:00 2001
-From: Anund <anundm@gmail.com>
-Date: Sun, 11 Oct 2026 17:00:20 +1100
-Subject: [PATCH 8/8] fix compilation errors from missing includes
-
----
- source/lib/att-tool/att_lib_wrapper.hpp         | 2 ++
- source/lib/att-tool/wave.hpp                    | 1 +
- source/lib/rocprofiler-sdk-rocpd/sql.cpp        | 1 +
- source/lib/rocprofiler-sdk/counters/metrics.cpp | 1 +
- source/lib/rocprofiler-sdk/counters/metrics.hpp | 1 +
- source/lib/rocprofiler-sdk/tests/status.cpp     | 1 +
- 6 files changed, 7 insertions(+)
-
-diff --git a/source/lib/att-tool/att_lib_wrapper.hpp b/source/lib/att-tool/att_lib_wrapper.hpp
-index e7e58c5991..7dcd000a43 100644
---- a/source/lib/att-tool/att_lib_wrapper.hpp
-+++ b/source/lib/att-tool/att_lib_wrapper.hpp
-@@ -28,9 +28,11 @@
- #include <rocprofiler-sdk/experimental/thread-trace/trace_decoder.h>
- 
- #include <algorithm>
-+#include <array>
- #include <fstream>
- #include <iostream>
- #include <map>
-+#include <memory>
- #include <vector>
- 
- namespace rocprofiler
-diff --git a/source/lib/att-tool/wave.hpp b/source/lib/att-tool/wave.hpp
-index 1a7b1adda6..65686d8ea3 100644
---- a/source/lib/att-tool/wave.hpp
-+++ b/source/lib/att-tool/wave.hpp
-@@ -29,6 +29,7 @@
- #include "waitcnt/analysis.hpp"
- #include "wstates.hpp"
- 
-+#include <array>
- #include <map>
- #include <unordered_map>
- #include <vector>
-diff --git a/source/lib/rocprofiler-sdk-rocpd/sql.cpp b/source/lib/rocprofiler-sdk-rocpd/sql.cpp
-index b052ec51c3..7e8742686e 100644
---- a/source/lib/rocprofiler-sdk-rocpd/sql.cpp
-+++ b/source/lib/rocprofiler-sdk-rocpd/sql.cpp
-@@ -39,6 +39,7 @@
- #include <fmt/ranges.h>
- 
- #include <dlfcn.h>
-+#include <fstream>
- #include <initializer_list>
- #include <unordered_map>
- 
-diff --git a/source/lib/rocprofiler-sdk/counters/metrics.cpp b/source/lib/rocprofiler-sdk/counters/metrics.cpp
-index 201ae4fd25..4780a0ba31 100644
---- a/source/lib/rocprofiler-sdk/counters/metrics.cpp
-+++ b/source/lib/rocprofiler-sdk/counters/metrics.cpp
-@@ -45,6 +45,7 @@
- #include <dlfcn.h>  // for dladdr
- #include <cstdint>
- #include <cstdlib>
-+#include <fstream>
- #include <memory>
- #include <vector>
- 
-diff --git a/source/lib/rocprofiler-sdk/counters/metrics.hpp b/source/lib/rocprofiler-sdk/counters/metrics.hpp
-index 7915bc8805..a893c2c9b3 100644
---- a/source/lib/rocprofiler-sdk/counters/metrics.hpp
-+++ b/source/lib/rocprofiler-sdk/counters/metrics.hpp
-@@ -35,6 +35,7 @@
- #include <unordered_map>
- #include <unordered_set>
- #include <vector>
-+#include <memory>
- 
- namespace rocprofiler
- {
-diff --git a/source/lib/rocprofiler-sdk/tests/status.cpp b/source/lib/rocprofiler-sdk/tests/status.cpp
-index a5a492101d..b01f511b99 100644
---- a/source/lib/rocprofiler-sdk/tests/status.cpp
-+++ b/source/lib/rocprofiler-sdk/tests/status.cpp
-@@ -25,6 +25,7 @@
- 
- #include <gtest/gtest.h>
- 
-+#include <iomanip>
- #include <string_view>
- 
- TEST(rocprofiler_lib, error_string)
--- 
-2.55.0
-
diff --git a/pkgs/development/rocm-modules/10/rocprofiler-sdk/0008-fix-missing-imports.patch b/pkgs/development/rocm-modules/10/rocprofiler-sdk/0008-fix-missing-imports.patch
new file mode 100644
index 000000000000..349abe1a8c32
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/rocprofiler-sdk/0008-fix-missing-imports.patch
@@ -0,0 +1,39 @@
+From eb45478c5bdc050d7107833e2f623f51612eacf9 Mon Sep 17 00:00:00 2001
+From: Anund <anundm@gmail.com>
+Date: Sun, 6 Dec 2026 13:47:03 +1100
+Subject: [PATCH 8/9] fix missing imports
+
+---
+ source/lib/rocprofiler-sdk/tests/status.cpp | 2 ++
+ source/lib/tests/buffering/buffering.hpp    | 2 ++
+ 2 files changed, 4 insertions(+)
+
+diff --git a/source/lib/rocprofiler-sdk/tests/status.cpp b/source/lib/rocprofiler-sdk/tests/status.cpp
+index a5a492101d3..0e8a0bb1bb2 100644
+--- a/source/lib/rocprofiler-sdk/tests/status.cpp
++++ b/source/lib/rocprofiler-sdk/tests/status.cpp
+@@ -25,6 +25,8 @@
+ 
+ #include <gtest/gtest.h>
+ 
++#include <iomanip>
++#include <iostream>
+ #include <string_view>
+ 
+ TEST(rocprofiler_lib, error_string)
+diff --git a/source/lib/tests/buffering/buffering.hpp b/source/lib/tests/buffering/buffering.hpp
+index f63ab05fadb..464e3194c59 100644
+--- a/source/lib/tests/buffering/buffering.hpp
++++ b/source/lib/tests/buffering/buffering.hpp
+@@ -24,6 +24,8 @@
+ 
+ #include "lib/common/container/record_header_buffer.hpp"
+ 
++#include <iomanip>
++#include <sstream>
+ #include <random>
+ #include <string>
+ #include <type_traits>
+-- 
+2.56.1
+
diff --git a/pkgs/development/rocm-modules/10/rocprofiler-sdk/0009-rocprofiler-sdk-guard-ompt-auto-start.patch b/pkgs/development/rocm-modules/10/rocprofiler-sdk/0009-rocprofiler-sdk-guard-ompt-auto-start.patch
deleted file mode 100644
index 147d79483318..000000000000
--- a/pkgs/development/rocm-modules/10/rocprofiler-sdk/0009-rocprofiler-sdk-guard-ompt-auto-start.patch
+++ /dev/null
@@ -1,50 +0,0 @@
-From 502d2df0ddd84f0f2fa718b9a02ee0f01f36dac1 Mon Sep 17 00:00:00 2001
-From: Luna Nova <git@lunnova.dev>
-Date: Tue, 2 Jun 2026 01:31:05 -0700
-Subject: [PATCH] [rocprofiler-sdk] don't auto-start OMPT tool before glog is
- initialized
-
-The OpenMP runtime resolves its weak ompt_start_tool to the strong symbol we
-export and calls it during OpenMP init. That can fire from an unrelated
-library's constructor (observed: OpenBLAS calling omp_get_num_places) while
-librocprofiler-sdk is still being dlopen'd. init_logging() then dereferences
-glog's gflags FLAGS_vmodule, whose backing pointer is still null until glog's
-static initializers run, and the process segfaults on `import torch`.
-
-The init order is not reliably fixable from here: a dependency cycle among the
-ROCm libraries makes the loader run our constructors before libglog's, so a
-flag set by our own constructor does not imply glog is ready. Instead gate the
-tool start on glog itself, by testing whether gflags has populated FLAGS_vmodule
-yet; reading the raw pointer is safe even before construction. It is read via an
-asm label because the gflags header only exposes it as a reference, which the
-compiler assumes is never null. Declining (nullptr) when glog is not yet ready
-is a valid OMPT "no tool" response; deliberate profiling (rocprofv3 preloads the
-tool early, before such constructors) is unaffected.
----
- source/lib/rocprofiler-sdk/ompt.cpp | 4 ++++
- 1 file changed, 4 insertions(+)
-
-diff --git a/source/lib/rocprofiler-sdk/ompt.cpp b/source/lib/rocprofiler-sdk/ompt.cpp
-index a9ccc57..3231087 100644
---- a/source/lib/rocprofiler-sdk/ompt.cpp
-+++ b/source/lib/rocprofiler-sdk/ompt.cpp
-@@ -199,6 +199,8 @@ finalize_ompt()
- }  // namespace ompt
- }  // namespace rocprofiler
-
-+extern void* const rocprofiler_glog_vmodule_flag asm("_ZN3fLS13FLAGS_vmoduleB5cxx11E");
-+
- extern "C" {
-
- rocprofiler_status_t
-@@ -245,6 +247,8 @@ ompt_start_tool(unsigned int omp_version, const char* runtime_version) ROCPROFIL
- ompt_start_tool_result_t*
- ompt_start_tool(unsigned int omp_version, const char* runtime_version)
- {
-+    if(rocprofiler_glog_vmodule_flag == nullptr) return nullptr;
-+
-     ::rocprofiler::registration::init_logging();
-     ::rocprofiler::registration::initialize();
-     return rocprofiler_ompt_start_tool(omp_version, runtime_version);
---
-2.54.0
diff --git a/pkgs/development/rocm-modules/10/rocprofiler-sdk/0009-silence-test-warning.patch b/pkgs/development/rocm-modules/10/rocprofiler-sdk/0009-silence-test-warning.patch
new file mode 100644
index 000000000000..f146d608862d
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/rocprofiler-sdk/0009-silence-test-warning.patch
@@ -0,0 +1,25 @@
+From f32e4b311fb7e7a711c525cfc06aaaf3a92a79bc Mon Sep 17 00:00:00 2001
+From: Anund <anundm@gmail.com>
+Date: Mon, 7 Dec 2026 13:12:46 +1100
+Subject: [PATCH 9/9] silence test warning
+
+---
+ tests/CMakeLists.txt | 2 ++
+ 1 file changed, 2 insertions(+)
+
+diff --git a/tests/CMakeLists.txt b/tests/CMakeLists.txt
+index 8e6d800dd18..939965c1f38 100644
+--- a/tests/CMakeLists.txt
++++ b/tests/CMakeLists.txt
+@@ -9,6 +9,8 @@ endif()
+ 
+ project(rocprofiler-sdk-tests LANGUAGES C CXX)
+ 
++add_compile_options(-Wno-gnu-anonymous-struct -Wno-nested-anon-types)
++
+ set(CMAKE_INSTALL_DEFAULT_COMPONENT_NAME "tests")
+ set(ROCPROFILER_SDK_TESTS_SOURCE_DIR "${PROJECT_SOURCE_DIR}")
+ set(ROCPROFILER_SDK_TESTS_BINARY_DIR "${PROJECT_BINARY_DIR}")
+-- 
+2.56.1
+
diff --git a/pkgs/development/rocm-modules/10/rocprofiler-sdk/default.nix b/pkgs/development/rocm-modules/10/rocprofiler-sdk/default.nix
index a93c5e93c4e3..dcc20094584c 100644
--- a/pkgs/development/rocm-modules/10/rocprofiler-sdk/default.nix
+++ b/pkgs/development/rocm-modules/10/rocprofiler-sdk/default.nix
@@ -10,6 +10,7 @@
   rocm-runtime,
   rocprofiler-register,
   rocprof-trace-decoder,
+  rocm-device-libs,
   aqlprofile,
   rocm-comgr,
   rocmUpdateScript,
@@ -27,14 +28,17 @@
   fmt,
   glog,
   gtest,
-  fetchpatch,
   yaml-cpp,
   elfio,
   nlohmann_json,
   makeWrapper,
+  callPackage,
   gpuTargets ? (clr.localGpuTargets or clr.gpuTargets),
   buildTests ? false,
   buildSamples ? false,
+  # TODO: has a docs target, wants to use git to pull doxygen-awesome-css
+  # for tests
+  rocprofiler-sdk,
 }:
 
 # FIXME: devendor remaining git submodules:
@@ -42,11 +46,12 @@
 #   external/gotcha     -> https://github.com/jrmadsen/GOTCHA
 #   external/perfetto   -> https://github.com/google/perfetto
 #   external/ptl        -> https://github.com/jrmadsen/PTL
+#   external/abseil-cpp -> https://github.com/abseil/abseil-cpp
 
 # rocprofiler-sdk is the home of rocprofv3
 stdenv.mkDerivation (finalAttrs: {
-  pname = "rocprofiler-sdk";
-  version = "7.2.4";
+  pname = "rocprofiler-sdk${clr.gpuArchSuffix}";
+  version = "10.0";
 
   outputs = [
     "out"
@@ -56,8 +61,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-systems";
-    tag = "rocm-${finalAttrs.version}";
-    hash = "sha256-7XCxu917Mgp3SQAKlTWj3ympgwOYW3aJFcOv/GhPk1c=";
+    tag = "therock-${finalAttrs.version}";
+    hash = "sha256-N83wTDI6R66pOnDdxYIS9SZy64o1fyHzj7awRJKXNp0=";
     fetchSubmodules = true;
     sparseCheckout = [
       "projects/rocprofiler-sdk"
@@ -81,6 +86,8 @@ stdenv.mkDerivation (finalAttrs: {
     rocm-cmake
     rocm-runtime
     rocprofiler-register
+    rocprof-trace-decoder
+    rocm-device-libs
     aqlprofile
     rocm-comgr
     libdrm
@@ -102,48 +109,34 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   patches = [
-    (fetchpatch {
-      # Fix missing amd_comgr linkage in pc-sampling integration test
-      url = "https://github.com/ROCm/rocm-systems/commit/94a4595a5d02bc066f7a32e1b2134a99a5231213.patch";
-      hash = "sha256-86Fx0bKL0pvXTwVN8QJL+yzCbMYkmMaKzcU4PYcW6ig=";
-      relative = "projects/rocprofiler-sdk";
-    })
-  ]
-  ++ [
-    # Just the missing CPackComponent reference sourced from this commit:
-    # https://github.com/ROCm/rocm-systems/commit/86ee7b2eb2273adaf1181ef9a6b2091465c6f0c7
-    ./0001-fix-missing-CPackComponent-cmake-include.patch
-  ]
-  ++ [
     # Can be removed when a release contains the changes found in this pr:
     # https://github.com/ROCm/rocm-systems/pull/4721
-    ./0002-allow-using-system-yaml-dependency.patch
-    ./0003-allow-using-system-elfio-dependency.patch
-    ./0004-allow-using-system-otf2-dependency.patch
-    ./0005-allow-using-system-json-dependency.patch
-    ./0006-fix-amd-comgr-resolution.patch
-  ]
-  ++ [
-    # Sourced from several commits that address issues with fmt, dropping conflicting changes no longer needed to build
-    # https://github.com/ROCm/rocm-systems/commit/36d9d33d90879bfbd406498011070ebd929a56b1
-    # https://github.com/ROCm/rocm-systems/commit/e2f588592ecfb0653ed5b3078753186325adf70a
-    # https://github.com/ROCm/rocm-systems/commit/86ee7b2eb2273adaf1181ef9a6b2091465c6f0c7 (just the fmt changes)
-    ./0007-fix-missing-includes-and-api-changes-with-fmt-v12.2..patch
+    # Not quite for 10.0
+    ./0001-allow-using-system-elfio-dependency.patch
+    ./0002-allow-using-system-otf2-dependency.patch
+    ./0003-allow-using-system-json-dependency.patch
+    ./0004-fix-amd-comgr-resolution.patch
   ]
   ++ [
     # One new import failure added to source commit:
     # https://github.com/ROCm/rocm-systems/pull/4721/changes/f7f24a54cbe55425fbefc87c7a3d0f4c85224948
     # which is also part of https://github.com/ROCm/rocm-systems/pull/4721
-    ./0008-fix-compilation-errors-from-missing-includes.patch
+    # limited down to fstream includes in 10.0. Likely removable during 10.1
+    ./fstream-include.patch
   ]
   ++ [
     # Prevent a segfault on `import torch` (and other consumers that link
     # librocprofiler-sdk for tracing) when OpenMP auto-discovers our
-    # ompt_start_tool before glog is initialized. Upstream incidentally fixes
-    # this by dropping glog in rocm-systems d80117889b3f
-    # "[rocprofiler-sdk] Migrate from glog to Abseil Logging (#4668)", which
-    # is too invasive (40 files + new abseil submodule) to backport.
-    ./0009-rocprofiler-sdk-guard-ompt-auto-start.patch
+    # ompt_start_tool before glog is initialized. Upstream patches this
+    # in https://github.com/ROCm/rocm-systems/pull/7789 10.3
+    ./0005-break-init-deadlock.patch
+  ]
+  ++ [
+    ./0006-fix-libdrm-and-sqlite-cmake-references.patch
+  ]
+  ++ lib.optionals buildTests [
+    ./0007-fix-gtest-wiring.patch
+    ./0008-fix-missing-imports.patch
   ];
 
   postPatch = ''
@@ -176,25 +169,28 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "ROCPROFILER_BUILD_SAMPLES" buildSamples)
     (lib.cmakeBool "ROCPROFILER_BUILD_BENCHMARK" false)
     (lib.cmakeBool "ROCPROFILER_BUILD_WERROR" false)
+    (lib.cmakeBool "ROCPROFILER_BUILD_SQLITE3" false)
     # rocprofiler-sdk's CMake file doesn't add this dependency properly.
-    "-DCMAKE_HIP_FLAGS=-I${rocm-runtime}/include"
-    "-DCMAKE_INSTALL_BINDIR=bin"
-    "-DCMAKE_INSTALL_LIBDIR=lib"
-    "-DCMAKE_INSTALL_INCLUDEDIR=include"
+    (lib.cmakeFeature "CMAKE_HIP_FLAGS" "-I${rocm-runtime}/include")
+    (lib.cmakeFeature "CMAKE_INSTALL_BINDIR" "bin")
+    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
+    (lib.cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" "include")
     # Required for rocprofiler-sdk-launch-compiler.sh
-    "-DCMAKE_INSTALL_LIBEXECDIR=libexec"
-    "--debug-find-pkg=amd_comgr"
-    "--trace-source=tests/pc_sampling/CMakeLists.txt"
-    "--trace-expand"
+    (lib.cmakeFeature "CMAKE_INSTALL_LIBEXECDIR" "libexec")
+    #"--debug-find-pkg=amd_comgr"
+    #"--trace-source=tests/pc_sampling/CMakeLists.txt"
+    #"--trace-expand"
+  ]
+  ++ lib.optionals buildTests [
+    (lib.cmakeBool "ROCPROFILER_BUILD_INTEGRATION_TESTS" false)
+    (lib.cmakeBool "ROCPROFILER_BUILD_GOOGLETEST" false)
+    (lib.cmakeBool "ROCPROFILER_BUILD_GHC_FS" false)
   ]
   ++ lib.optionals (buildTests || buildSamples) [
     # rocprofiler-sdk normally doesn't depend on which GPU is in the system, only when
     # building tests or samples.
     (lib.cmakeFeature "GPU_TARGETS" (lib.concatStringsSep ";" gpuTargets))
   ];
-  cxxCMakeFlags = [
-    "-Wno-unused-variable"
-  ];
 
   doCheck = false; # Requires GPU
 
@@ -215,6 +211,10 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru.updateScript = rocmUpdateScript { inherit finalAttrs; };
+  passthru.tests.rocprofiler-sdkTested = rocprofiler-sdk.override {
+    buildTests = true;
+    buildSamples = true;
+  };
 
   meta = {
     description = "ROCm GPU performance analysis SDK";
diff --git a/pkgs/development/rocm-modules/10/rocprofiler-sdk/fstream-include.patch b/pkgs/development/rocm-modules/10/rocprofiler-sdk/fstream-include.patch
new file mode 100644
index 000000000000..37fd28fbd64a
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/rocprofiler-sdk/fstream-include.patch
@@ -0,0 +1,36 @@
+diff --git a/source/lib/rocprofiler-sdk-rocattach/auxv.cpp b/source/lib/rocprofiler-sdk-rocattach/auxv.cpp
+index e3093b4d578..24ff6976756 100644
+--- a/source/lib/rocprofiler-sdk-rocattach/auxv.cpp
++++ b/source/lib/rocprofiler-sdk-rocattach/auxv.cpp
+@@ -26,6 +26,7 @@
+ #include "auxv.hpp"
+ 
+ #include <vector>
++#include <fstream>
+ 
+ namespace fs = rocprofiler::common::filesystem;
+ 
+diff --git a/source/lib/rocprofiler-sdk-rocpd/sql.cpp b/source/lib/rocprofiler-sdk-rocpd/sql.cpp
+index 01faadb0c5e..d012601db44 100644
+--- a/source/lib/rocprofiler-sdk-rocpd/sql.cpp
++++ b/source/lib/rocprofiler-sdk-rocpd/sql.cpp
+@@ -49,6 +49,7 @@
+ #include <yaml-cpp/parser.h>
+ 
+ #include <dlfcn.h>
++#include <fstream>
+ #include <cstddef>
+ #include <initializer_list>
+ #include <unordered_map>
+diff --git a/source/lib/rocprofiler-sdk/counters/metrics.cpp b/source/lib/rocprofiler-sdk/counters/metrics.cpp
+index c17306a691b..b9b88b58199 100644
+--- a/source/lib/rocprofiler-sdk/counters/metrics.cpp
++++ b/source/lib/rocprofiler-sdk/counters/metrics.cpp
+@@ -49,6 +49,7 @@
+ #include <dlfcn.h>  // for dladdr
+ #include <cstdint>
+ #include <cstdlib>
++#include <fstream>
+ #include <map>
+ #include <memory>
+ #include <system_error>
