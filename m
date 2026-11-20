From: "Long Huynh Huu" <long@putputlaw.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] tracy: 0.15.0 -> 0.15.1
Date: Fri, 20 Nov 2026 15:06:58 +0000
Message-ID: <590887.patch.da241c03a3fd@nixpkgs.nixlore.dev>
In-Reply-To: <590887@nixpkgs.nixlore.dev>
References: <590887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590887/commits/da241c03a3fd9a6974ba9a9dff30911aa0d5eafd
X-GitHub-Login: cornservant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../allow-any-pandoc-version-0.15.1.patch     | 106 ++++++++++++++++++
 pkgs/by-name/tr/tracy/package-versions.nix    |   1 -
 .../tracy/tracy-0.15-use-system-usearch.patch |  30 -----
 pkgs/by-name/tr/tracy/tracy-0.15.nix          |  21 ++--
 4 files changed, 115 insertions(+), 43 deletions(-)
 create mode 100644 pkgs/by-name/tr/tracy/allow-any-pandoc-version-0.15.1.patch
 delete mode 100644 pkgs/by-name/tr/tracy/tracy-0.15-use-system-usearch.patch

diff --git a/pkgs/by-name/tr/tracy/allow-any-pandoc-version-0.15.1.patch b/pkgs/by-name/tr/tracy/allow-any-pandoc-version-0.15.1.patch
new file mode 100644
index 000000000000..037e6de5121d
--- /dev/null
+++ b/pkgs/by-name/tr/tracy/allow-any-pandoc-version-0.15.1.patch
@@ -0,0 +1,106 @@
+From 6dceed6ff731f6027a705685e08d2d7653e89f15 Mon Sep 17 00:00:00 2001
+From: Long Huynh Huu <long@putputlaw.de>
+Date: Thu, 24 Dec 2026 09:35:45 +0100
+Subject: [PATCH] allow any pandoc version
+
+---
+ cmake/manual.cmake | 87 ----------------------------------------------
+ 1 file changed, 87 deletions(-)
+
+diff --git a/cmake/manual.cmake b/cmake/manual.cmake
+index 3b3b2d80..a92e33e2 100644
+--- a/cmake/manual.cmake
++++ b/cmake/manual.cmake
+@@ -1,89 +1,2 @@
+-set(PANDOC_VERSION 3.12.1)
+-
+ find_package(Python3 COMPONENTS Interpreter REQUIRED)
+-
+ find_program(TRACY_PANDOC pandoc)
+-if(TRACY_PANDOC)
+-    execute_process(
+-        COMMAND ${TRACY_PANDOC} --version
+-        OUTPUT_VARIABLE _pandoc_version
+-        OUTPUT_STRIP_TRAILING_WHITESPACE
+-        RESULT_VARIABLE _pandoc_rc
+-        ERROR_QUIET)
+-    string(REGEX MATCH "pandoc [0-9.]+" _pandoc_version "${_pandoc_version}")
+-    if(NOT _pandoc_rc EQUAL 0 OR NOT _pandoc_version STREQUAL "pandoc ${PANDOC_VERSION}")
+-        set(TRACY_PANDOC "")
+-    endif()
+-endif()
+-if(TRACY_PANDOC)
+-    message(STATUS "Using system pandoc ${PANDOC_VERSION}: ${TRACY_PANDOC}")
+-else()
+-    if(WIN32)
+-        # ARM64 Windows runs the x86_64 pandoc build under emulation.
+-        if(NOT CMAKE_HOST_SYSTEM_PROCESSOR MATCHES "^(x86_64|AMD64|amd64|ARM64)$")
+-            message(FATAL_ERROR "No pinned pandoc ${PANDOC_VERSION} binary for ${CMAKE_HOST_SYSTEM_PROCESSOR}; install pandoc ${PANDOC_VERSION}")
+-        endif()
+-        set(_pandoc_asset pandoc-${PANDOC_VERSION}-windows-x86_64.zip)
+-        set(_pandoc_hash 6ef431cb20b2c24a0371fc19200dc49d452be54b1b5c9239f3462841ef53e587)
+-        set(_pandoc_exe pandoc-${PANDOC_VERSION}/pandoc.exe)
+-    elseif(APPLE)
+-        if(CMAKE_HOST_SYSTEM_PROCESSOR MATCHES "^(arm64|aarch64)$")
+-            set(_pandoc_asset pandoc-${PANDOC_VERSION}-arm64-macOS.zip)
+-            set(_pandoc_hash c2146cf33a583f3ac93eccddf1bb662371d5cfcce1aad1c87ad860cca1435d46)
+-            set(_pandoc_exe pandoc-${PANDOC_VERSION}-arm64/bin/pandoc)
+-        elseif(CMAKE_HOST_SYSTEM_PROCESSOR MATCHES "^(x86_64|AMD64|amd64)$")
+-            set(_pandoc_asset pandoc-${PANDOC_VERSION}-x86_64-macOS.zip)
+-            set(_pandoc_hash 81ed3e2cfecf096df15d407152f89a684fd65221082b919963f738e977fad3bc)
+-            set(_pandoc_exe pandoc-${PANDOC_VERSION}-x86_64/bin/pandoc)
+-        else()
+-            message(FATAL_ERROR "No pinned pandoc ${PANDOC_VERSION} binary for ${CMAKE_HOST_SYSTEM_PROCESSOR}; install pandoc ${PANDOC_VERSION}")
+-        endif()
+-    else()
+-        if(CMAKE_HOST_SYSTEM_PROCESSOR MATCHES "^(aarch64|arm64)$")
+-            set(_pandoc_asset pandoc-${PANDOC_VERSION}-linux-arm64.tar.gz)
+-            set(_pandoc_hash 445d96fd08801fe636cab1158b4f017ee320ac3b7446328b4fe2f902117b19b9)
+-            set(_pandoc_exe pandoc-${PANDOC_VERSION}/bin/pandoc)
+-        elseif(CMAKE_HOST_SYSTEM_PROCESSOR MATCHES "^(x86_64|AMD64|amd64)$")
+-            set(_pandoc_asset pandoc-${PANDOC_VERSION}-linux-amd64.tar.gz)
+-            set(_pandoc_hash d0c90410e90204c9ca83b8539fac5c7aed01fd537207e4585849f8abc5df20b8)
+-        set(_pandoc_exe pandoc-${PANDOC_VERSION}/bin/pandoc)
+-        else()
+-            message(FATAL_ERROR "No pinned pandoc ${PANDOC_VERSION} binary for ${CMAKE_HOST_SYSTEM_PROCESSOR}; install pandoc ${PANDOC_VERSION}")
+-        endif()
+-    endif()
+-
+-    # Shared cache: $PANDOC_CACHE_DIR, else the platform user cache directory.
+-    if(DEFINED ENV{PANDOC_CACHE_DIR})
+-        set(_pandoc_cache $ENV{PANDOC_CACHE_DIR})
+-    elseif(WIN32)
+-        set(_pandoc_cache $ENV{LOCALAPPDATA}/tracy/pandoc)
+-    elseif(APPLE)
+-        set(_pandoc_cache $ENV{HOME}/Library/Caches/tracy/pandoc)
+-    elseif(DEFINED ENV{XDG_CACHE_HOME})
+-        set(_pandoc_cache $ENV{XDG_CACHE_HOME}/tracy/pandoc)
+-    else()
+-        set(_pandoc_cache $ENV{HOME}/.cache/tracy/pandoc)
+-    endif()
+-
+-    set(TRACY_PANDOC ${_pandoc_cache}/${_pandoc_exe})
+-    if(NOT EXISTS ${TRACY_PANDOC})
+-        # Concurrent configures on a cold cache can collide; worst case the
+-        # hash check fails and a rerun succeeds.
+-        message(STATUS "Downloading pandoc ${PANDOC_VERSION} (${_pandoc_asset})")
+-        file(MAKE_DIRECTORY ${_pandoc_cache})
+-        file(DOWNLOAD
+-            https://github.com/jgm/pandoc/releases/download/${PANDOC_VERSION}/${_pandoc_asset}
+-            ${_pandoc_cache}/pandoc.archive
+-            EXPECTED_HASH SHA256=${_pandoc_hash}
+-            STATUS _pandoc_download)
+-        list(GET _pandoc_download 0 _pandoc_download_rc)
+-        if(NOT _pandoc_download_rc STREQUAL "0")
+-            file(REMOVE ${_pandoc_cache}/pandoc.archive)
+-            message(FATAL_ERROR "Failed to download pandoc ${PANDOC_VERSION}: ${_pandoc_download}")
+-        endif()
+-        file(ARCHIVE_EXTRACT
+-            INPUT ${_pandoc_cache}/pandoc.archive
+-            DESTINATION ${_pandoc_cache})
+-        file(REMOVE ${_pandoc_cache}/pandoc.archive)
+-    endif()
+-endif()
+-- 
+2.56.1
+
diff --git a/pkgs/by-name/tr/tracy/package-versions.nix b/pkgs/by-name/tr/tracy/package-versions.nix
index adecab197bc6..2d0327b1c93f 100644
--- a/pkgs/by-name/tr/tracy/package-versions.nix
+++ b/pkgs/by-name/tr/tracy/package-versions.nix
@@ -243,7 +243,6 @@ rec {
         html-tidy
         python3
         pandoc
-        usearch
         ;
     }
   );
diff --git a/pkgs/by-name/tr/tracy/tracy-0.15-use-system-usearch.patch b/pkgs/by-name/tr/tracy/tracy-0.15-use-system-usearch.patch
deleted file mode 100644
index 7880d472c91c..000000000000
--- a/pkgs/by-name/tr/tracy/tracy-0.15-use-system-usearch.patch
+++ /dev/null
@@ -1,30 +0,0 @@
-From a05ad8b64e06c1eabceb1a3e123e95180de10cc4 Mon Sep 17 00:00:00 2001
-From: Long Huynh Huu <long@putputlaw.de>
-Date: Mon, 30 Nov 2026 16:25:20 +0100
-Subject: [PATCH] use system usearch
-
----
- cmake/vendor.cmake | 7 +------
- 1 file changed, 1 insertion(+), 6 deletions(-)
-
-diff --git a/cmake/vendor.cmake b/cmake/vendor.cmake
-index 5aa222eb..74a8fc11 100644
---- a/cmake/vendor.cmake
-+++ b/cmake/vendor.cmake
-@@ -282,12 +282,7 @@ if(VENDOR_GUI)
- 
-         # usearch
- 
--        CPMAddPackage(
--            NAME usearch
--            GITHUB_REPOSITORY unum-cloud/usearch
--            GIT_TAG v2.26.4
--            EXCLUDE_FROM_ALL TRUE
--        )
-+        add_library(usearch INTERFACE)
- 
-         # pugixml
- 
--- 
-2.56.1
-
diff --git a/pkgs/by-name/tr/tracy/tracy-0.15.nix b/pkgs/by-name/tr/tracy/tracy-0.15.nix
index 3398ab411c08..ee7d86ea2629 100644
--- a/pkgs/by-name/tr/tracy/tracy-0.15.nix
+++ b/pkgs/by-name/tr/tracy/tracy-0.15.nix
@@ -8,14 +8,12 @@
   html-tidy,
   python3,
   pandoc,
-  usearch,
 }:
 {
-  version = "0.15.0";
-  srcHash = "sha256-Jzlw1wXNQ/pYhIK+jN47SGCMPftdH4QoDrmh36++VXE=";
+  version = "0.15.1";
+  srcHash = "sha256-r+s66sq6FhxYxrbI5pAAGvNCRqiuo1ZtnDmC+ss9sGQ=";
   patches = [
-    ./allow-any-pandoc-version.patch
-    ./tracy-0.15-use-system-usearch.patch
+    ./allow-any-pandoc-version-0.15.1.patch
   ];
   extraNativeBuildInputs = [
     python3
@@ -27,15 +25,14 @@
     zstd
     nlohmann_json
     html-tidy
-    usearch
   ];
   cpmSrcs = [
     (fetchFromGitHub {
       name = "ImGui";
       owner = "ocornut";
       repo = "imgui";
-      rev = "v1.93.0-docking";
-      hash = "sha256-NCD0li4ECPSFhhU0egSWMiYNBKSJDoB80rSOUiRAQ6c=";
+      rev = "v1.93.1-docking";
+      hash = "sha256-+/inTKzb/8y8sEYEuVIU/6o9GtT706WvkADn/TLOfrE=";
     })
     (fetchFromGitHub {
       name = "nfd";
@@ -49,8 +46,8 @@
       name = "md4c";
       owner = "mity";
       repo = "md4c";
-      rev = "60e8065cfccd5d7ac561115f9a9bfbdf811f5cc9";
-      hash = "sha256-rYZQlk25Gken1Ba2m0l50UEXEdQKIZ93Bb8L2FV4tzU=";
+      rev = "f9e5eb232b95b737373ae706648cb75bd259ed1a";
+      hash = "sha256-I64vYqA55HZv1EiBUmg7fMjXsk9HPtWIXkR4d8Im0hA=";
     })
     (fetchFromGitHub {
       name = "PPQSort";
@@ -78,8 +75,8 @@
       name = "base64";
       owner = "aklomp";
       repo = "base64";
-      rev = "v0.5.2";
-      hash = "sha256-dIaNfQ/znpAdg0/vhVNTfoaG7c8eFrdDTI0QDHcghXU=";
+      rev = "v0.6.0";
+      hash = "sha256-yZhD0QNJbNsx/Zyd6joBenAJJ49Zc2Ry0hZIphbuQr0=";
     })
   ];
 }
