From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] heaptrack: 1.5.0-unstable-2025-07-21 -> 1.5.0-unstable-2026-12-19
Date: Thu, 05 Nov 2026 21:31:04 +0000
Message-ID: <583792.patch.965c881757fb@nixpkgs.nixlore.dev>
In-Reply-To: <583792@nixpkgs.nixlore.dev>
References: <583792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583792/commits/965c881757fb7bd5b8b25ec439295770edb783aa
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/heaptrack/boost-189.patch     | 26 -------------------
 .../he/heaptrack/cmake-minimum-required.patch | 10 -------
 pkgs/by-name/he/heaptrack/package.nix         | 11 +++-----
 3 files changed, 3 insertions(+), 44 deletions(-)
 delete mode 100644 pkgs/by-name/he/heaptrack/boost-189.patch
 delete mode 100644 pkgs/by-name/he/heaptrack/cmake-minimum-required.patch

diff --git a/pkgs/by-name/he/heaptrack/boost-189.patch b/pkgs/by-name/he/heaptrack/boost-189.patch
deleted file mode 100644
index 463a8e1015db..000000000000
--- a/pkgs/by-name/he/heaptrack/boost-189.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index b859fbd..4ed051c 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -25,7 +25,7 @@ if (APPIMAGE_BUILD)
- endif()
-
- include(FeatureSummary)
--find_package(Boost 1.60.0 ${REQUIRED_IN_APPIMAGE} COMPONENTS system filesystem iostreams container)
-+find_package(Boost 1.60.0 ${REQUIRED_IN_APPIMAGE} COMPONENTS filesystem iostreams container)
- set_package_properties(Boost PROPERTIES TYPE RECOMMENDED PURPOSE "Boost container libraries can greatly improve performance (via pmr allocators)")
- find_package(Threads REQUIRED)
- find_package(ZLIB REQUIRED)
-diff --git a/src/analyze/CMakeLists.txt b/src/analyze/CMakeLists.txt
-index 8e16ff2..340eb7f 100644
---- a/src/analyze/CMakeLists.txt
-+++ b/src/analyze/CMakeLists.txt
-@@ -2,7 +2,7 @@ if (ECM_FOUND)
-     include(ECMEnableSanitizers)
- endif()
-
--find_package(Boost 1.41.0 REQUIRED COMPONENTS iostreams program_options system filesystem)
-+find_package(Boost 1.41.0 REQUIRED COMPONENTS iostreams program_options filesystem)
-
- configure_file(analyze_config.h.cmake ${CMAKE_CURRENT_BINARY_DIR}/analyze_config.h)
-
diff --git a/pkgs/by-name/he/heaptrack/cmake-minimum-required.patch b/pkgs/by-name/he/heaptrack/cmake-minimum-required.patch
deleted file mode 100644
index 5e055fa6ba53..000000000000
--- a/pkgs/by-name/he/heaptrack/cmake-minimum-required.patch
+++ /dev/null
@@ -1,10 +0,0 @@
-diff --git a/3rdparty/robin-map/CMakeLists.txt b/3rdparty/robin-map/CMakeLists.txt
-index fab865a..6cbd8c9 100644
---- a/3rdparty/robin-map/CMakeLists.txt
-+++ b/3rdparty/robin-map/CMakeLists.txt
-@@ -1,4 +1,4 @@
--cmake_minimum_required(VERSION 3.5)
-+cmake_minimum_required(VERSION 3.10)
-
- project(tsl-robin-map VERSION 1.3.0 LANGUAGES CXX)
-
diff --git a/pkgs/by-name/he/heaptrack/package.nix b/pkgs/by-name/he/heaptrack/package.nix
index 4a06fd6dbae3..a77ebdf467e0 100644
--- a/pkgs/by-name/he/heaptrack/package.nix
+++ b/pkgs/by-name/he/heaptrack/package.nix
@@ -16,21 +16,16 @@
 
 stdenv.mkDerivation {
   pname = "heaptrack";
-  version = "1.5.0-unstable-2025-07-21";
+  version = "1.5.0-unstable-2026-12-19";
 
   src = fetchFromGitLab {
     domain = "invent.kde.org";
     owner = "sdk";
     repo = "heaptrack";
-    rev = "9db5d53df554959478575e080648f6854d362faf";
-    hash = "sha256-8NLpp/+PK3wIB5Sx0Z1185DCDQ18zsGj9Wp5YNKgX8E=";
+    rev = "a872f4c42f5491bdb80f1dce6b32d82f61825e6f";
+    hash = "sha256-+IrADFC9915d4T5jfChENDnII+5ziiFVVjPvrxM7u38=";
   };
 
-  patches = [
-    ./boost-189.patch
-    ./cmake-minimum-required.patch
-  ];
-
   nativeBuildInputs = [
     cmake
     kdePackages.extra-cmake-modules
