From: "Long Huynh Huu" <long@putputlaw.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] tracy: package versions 0.15.0 (latest) and 0.14.1
Date: Fri, 20 Nov 2026 15:06:55 +0000
Message-ID: <590887.patch.df5164a4d52b@nixpkgs.nixlore.dev>
In-Reply-To: <590887@nixpkgs.nixlore.dev>
References: <590887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590887/commits/df5164a4d52bcd9823f2f9de02fb0156467c880f
X-GitHub-Login: cornservant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261120150655.pVZ9JapHKLBdq9LQJhxgpHUI7ENAkEavzVSnknl9Mfg@z>

---
 pkgs/by-name/tr/tracy/README.md               |  38 +++++++
 .../tr/tracy/allow-any-pandoc-version.patch   | 105 ++++++++++++++++++
 pkgs/by-name/tr/tracy/package-versions.nix    |  46 ++++++--
 pkgs/by-name/tr/tracy/package.nix             |  10 +-
 pkgs/by-name/tr/tracy/tracy-0.12.nix          |   1 -
 pkgs/by-name/tr/tracy/tracy-0.14.nix          |  81 ++++++++++++++
 pkgs/by-name/tr/tracy/tracy-0.15.nix          |  90 +++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 +
 8 files changed, 359 insertions(+), 14 deletions(-)
 create mode 100644 pkgs/by-name/tr/tracy/allow-any-pandoc-version.patch
 create mode 100644 pkgs/by-name/tr/tracy/tracy-0.14.nix
 create mode 100644 pkgs/by-name/tr/tracy/tracy-0.15.nix

diff --git a/pkgs/by-name/tr/tracy/README.md b/pkgs/by-name/tr/tracy/README.md
index 428e499bf586..e70914dd3da1 100644
--- a/pkgs/by-name/tr/tracy/README.md
+++ b/pkgs/by-name/tr/tracy/README.md
@@ -79,6 +79,44 @@ to provide dependencies to upstream's cmake build environment.
 | wayland-protocols    | 1.37             | 1.46        | nixpkgs               | XML protocol files only        |
 | zstd                 | 1.5.6            | 1.5.7       | nixpkgs FindPackage   | `Findzstd.cmake` alias         |
 
+### Tracy 0.14.x
+
+| Dependency           | Tracy Ver       | nixpkgs Ver | Strategy            | Notes                                   |
+|----------------------|-----------------|-------------|---------------------|-----------------------------------------|
+| base64               | 0.5.2           | -           | vendored            | Not in nixpkgs                          |
+| capstone             | 6.0.0-Alpha5    | 5.0.9       | vendored            | Needs v6 alpha                          |
+| curl                 | 8.21.0          | 8.23.0      | nixpkgs             |                                         |
+| ImGui                | 1.92.9b-docking | 1.91.4      | vendored            | Needs docking branch                    |
+| html-tidy            | 5.8.0           | 5.8.0       | nixpkgs FindPackage | `Findtidy.cmake` shim                   |
+| md4c                 | 65c6c9d         | 0.5.3       | vendored            | Needs footnote reference support        |
+| nfd                  | 3cd252a patched | 1.3.0       | vendored            | Tracy applies patch                     |
+| nlohmann_json        | 3.12.0          | 3.12.0      | nixpkgs FindPackage | `Findjson.cmake` shim                   |
+| PackageProject.cmake | 1.11.1          | -           | vendored            | Transitive dep of PPQSort               |
+| PPQSort              | 1.0.6           | -           | vendored            | Not in nixpkgs                          |
+| pugixml              | 1.16            | 1.16        | nixpkgs             |                                         |
+| usearch              | 2.26.0          | 2.26.0      | vendored            | Nixpkgs version doesn't provide headers |
+| zstd                 | 1.5.7           | 1.5.7       | nixpkgs FindPackage | `Findusearch.cmake` alias               |
+
+### Tracy 0.15.x
+
+| Dependency           | Tracy Ver      | nixpkgs Ver | Strategy            | Notes                                   |
+|----------------------|----------------|-------------|---------------------|-----------------------------------------|
+| base64               | 0.5.2          | -           | vendored            | Not in nixpkgs                          |
+| capstone             | 6.0.0-Alpha11  | 5.0.9       | vendored            | Needs v6 alpha                          |
+| curl                 | 8.23.0         | 8.23.0      | nixpkgs             |                                         |
+| ImGui                | 1.93.0-docking | 1.91.4      | vendored            | Needs docking branch                    |
+| html-tidy            | 5.8.0          | 5.8.0       | nixpkgs FindPackage | `Findtidy.cmake` shim                   |
+| md4c                 | 60e8065        | 0.5.3       | vendored            | Needs footnote reference support        |
+| nfd                  | 1.4.1 patched  | 1.3.0       | vendored            |                                         |
+| nlohmann_json        | 3.12.0         | 3.12.0      | nixpkgs FindPackage | `Findjson.cmake` shim                   |
+| PackageProject.cmake | 1.11.1         | -           | vendored            | Transitive dep of PPQSort               |
+| PPQSort              | 1.0.6 patched  | -           | vendored            | Not in nixpkgs                          |
+| pugixml              | 1.16           | 1.16        | nixpkgs             |                                         |
+| usearch              | 2.26.4         | 2.26.0      | vendored            | Nixpkgs version doesn't provide headers |
+| pandoc               | 3.12.1         | 3.7.0.2     | nixpkgs             |                                         |
+| python3              | -              | 3.14.10     | nixpkgs             |                                         |
+| zstd                 | 1.5.7          | 1.5.7       | nixpkgs FindPackage | `Findusearch.cmake` alias               |
+
 ## Devendoring Strategies
 
 ## Strategy: nixpkgs
diff --git a/pkgs/by-name/tr/tracy/allow-any-pandoc-version.patch b/pkgs/by-name/tr/tracy/allow-any-pandoc-version.patch
new file mode 100644
index 000000000000..cc85bf4b57c2
--- /dev/null
+++ b/pkgs/by-name/tr/tracy/allow-any-pandoc-version.patch
@@ -0,0 +1,105 @@
+From 8086e4aca7d0560c910b6c178a31a5b7fa0109c8 Mon Sep 17 00:00:00 2001
+From: Long Huynh Huu <long@putputlaw.de>
+Date: Mon, 30 Nov 2026 16:30:39 +0100
+Subject: [PATCH] allow any pandoc version
+
+---
+ cmake/manual.cmake | 86 ----------------------------------------------
+ 1 file changed, 86 deletions(-)
+
+diff --git a/cmake/manual.cmake b/cmake/manual.cmake
+index abc562b7..a92e33e2 100644
+--- a/cmake/manual.cmake
++++ b/cmake/manual.cmake
+@@ -1,88 +1,2 @@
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
+-        if(NOT CMAKE_HOST_SYSTEM_PROCESSOR MATCHES "^(x86_64|AMD64|amd64)$")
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
index 7749d347f22e..7c86d5b4a02a 100644
--- a/pkgs/by-name/tr/tracy/package-versions.nix
+++ b/pkgs/by-name/tr/tracy/package-versions.nix
@@ -2,10 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchFromGitLab,
   fetchpatch,
-  fetchurl,
-  callPackage,
 
   coreutils,
   cmake,
@@ -36,6 +33,8 @@
   nlohmann_json,
   nativefiledialog-extended,
   html-tidy,
+  python3,
+  pandoc,
 }:
 
 assert withGtkFileSelector -> stdenv.hostPlatform.isLinux;
@@ -48,6 +47,7 @@ let
       cpmSrcs ? [ ],
       patches ? [ ],
       extraBuildInputs ? [ ],
+      extraNativeBuildInputs ? [ ],
     }:
     stdenv.mkDerivation {
       patches =
@@ -95,6 +95,7 @@ let
         ninja
         pkg-config
       ]
+      ++ extraNativeBuildInputs
       ++ lib.optionals stdenv.hostPlatform.isLinux [ wayland-scanner ]
       ++ lib.optionals stdenv.cc.isClang [ stdenv.cc.cc.libllvm ];
 
@@ -172,8 +173,10 @@ let
         install -D -m 0555 update/build/tracy-update -t $out/bin
       ''
       + lib.optionalString stdenv.hostPlatform.isLinux ''
-        substituteInPlace extra/desktop/tracy.desktop \
-          --replace-fail Exec=/usr/bin/tracy Exec=tracy
+        ${lib.optionalString (lib.versionOlder version "0.14.0") ''
+          substituteInPlace extra/desktop/tracy.desktop \
+            --replace-fail Exec=/usr/bin/tracy Exec=tracy
+        ''}
 
         install -D -m 0444 extra/desktop/application-tracy.xml $out/share/mime/packages/application-tracy.xml
         install -D -m 0444 extra/desktop/tracy.desktop $out/share/applications/tracy.desktop
@@ -211,7 +214,6 @@ rec {
     import ./tracy-0.12.nix {
       inherit
         fetchFromGitHub
-        fetchFromGitLab
         zstd
         nativefiledialog-extended
         ;
@@ -234,5 +236,35 @@ rec {
     }
   );
 
-  tracy_latest = tracy_0_13;
+  tracy_0_14 = mkTracyPackage (
+    import ./tracy-0.14.nix {
+      inherit
+        fetchFromGitHub
+
+        pugixml
+        curl
+        zstd
+        nlohmann_json
+        html-tidy
+        ;
+    }
+  );
+
+  tracy_0_15 = mkTracyPackage (
+    import ./tracy-0.15.nix {
+      inherit
+        fetchFromGitHub
+
+        pugixml
+        curl
+        zstd
+        nlohmann_json
+        html-tidy
+        python3
+        pandoc
+        ;
+    }
+  );
+
+  tracy_latest = tracy_0_15;
 }
diff --git a/pkgs/by-name/tr/tracy/package.nix b/pkgs/by-name/tr/tracy/package.nix
index bbf2cf6bf651..0a5280a33a8c 100644
--- a/pkgs/by-name/tr/tracy/package.nix
+++ b/pkgs/by-name/tr/tracy/package.nix
@@ -2,10 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchFromGitLab,
   fetchpatch,
-  fetchurl,
-  callPackage,
 
   coreutils,
   cmake,
@@ -36,6 +33,8 @@
   nlohmann_json,
   nativefiledialog-extended,
   html-tidy,
+  python3,
+  pandoc,
 }:
 
 (import ./package-versions.nix {
@@ -43,10 +42,7 @@
     lib
     stdenv
     fetchFromGitHub
-    fetchFromGitLab
     fetchpatch
-    fetchurl
-    callPackage
 
     coreutils
     cmake
@@ -77,5 +73,7 @@
     nlohmann_json
     nativefiledialog-extended
     html-tidy
+    python3
+    pandoc
     ;
 }).tracy_latest
diff --git a/pkgs/by-name/tr/tracy/tracy-0.12.nix b/pkgs/by-name/tr/tracy/tracy-0.12.nix
index b6204f9f833a..8d70fd97a330 100644
--- a/pkgs/by-name/tr/tracy/tracy-0.12.nix
+++ b/pkgs/by-name/tr/tracy/tracy-0.12.nix
@@ -1,6 +1,5 @@
 {
   fetchFromGitHub,
-  fetchFromGitLab,
 
   zstd,
   nativefiledialog-extended,
diff --git a/pkgs/by-name/tr/tracy/tracy-0.14.nix b/pkgs/by-name/tr/tracy/tracy-0.14.nix
new file mode 100644
index 000000000000..a9d60cc6a144
--- /dev/null
+++ b/pkgs/by-name/tr/tracy/tracy-0.14.nix
@@ -0,0 +1,81 @@
+{
+  fetchFromGitHub,
+
+  pugixml,
+  curl,
+  zstd,
+  nlohmann_json,
+  html-tidy,
+}:
+{
+  version = "0.14.1";
+  srcHash = "sha256-vcLI9jb7eYcR162LgBQ2P4A0oiZuYRfYRQiDhlAk5TI=";
+  extraBuildInputs = [
+    pugixml
+    curl
+    zstd
+    nlohmann_json
+    html-tidy
+  ];
+  cpmSrcs = [
+    (fetchFromGitHub {
+      name = "ImGui";
+      owner = "ocornut";
+      repo = "imgui";
+      rev = "v1.92.9b-docking";
+      hash = "sha256-PknWLxYuXQ73TCFN+eKOJDNLGbg/ZqKSF6mFxkJG6vI=";
+    })
+    (fetchFromGitHub {
+      name = "nfd";
+      owner = "btzy";
+      repo = "nativefiledialog-extended";
+      rev = "3cd252a8f7ca32419b1ca235c2990ba6a0ecba7c";
+      fetchSubmodules = true;
+      hash = "sha256-BV4FdH+AfNXAbLfipBPMGkJmggo59Kf4NIgKQ0hsB9g=";
+    })
+    (fetchFromGitHub {
+      name = "md4c";
+      owner = "mity";
+      repo = "md4c";
+      rev = "65c6c9d72cebd9a731aaa5597414ce04d9ea5de3";
+      hash = "sha256-UMIebye8pQkiTjhbz3btTqPapzoqOnPHrtbPitc717A=";
+    })
+    (fetchFromGitHub {
+      name = "PPQSort";
+      owner = "GabTux";
+      repo = "PPQSort";
+      rev = "v1.0.6";
+      hash = "sha256-HgM+p2QGd9C8A8l/VaEB+cLFDrY2HU6mmXyTNh7xd0A=";
+    })
+    # Transitive from PPQSort
+    (fetchFromGitHub {
+      name = "PackageProject.cmake";
+      owner = "TheLartians";
+      repo = "PackageProject.cmake";
+      rev = "v1.11.1";
+      hash = "sha256-E7WZSYDlss5bidbiWL1uX41Oh6JxBRtfhYsFU19kzIw=";
+    })
+    (fetchFromGitHub {
+      name = "capstone";
+      owner = "capstone-engine";
+      repo = "capstone";
+      rev = "6.0.0-Alpha5";
+      hash = "sha256-18PTj4hvBw8RTgzaFGeaDbBfkxmotxSoGtprIjcEuVg=";
+    })
+    (fetchFromGitHub {
+      name = "base64";
+      owner = "aklomp";
+      repo = "base64";
+      rev = "v0.5.2";
+      hash = "sha256-dIaNfQ/znpAdg0/vhVNTfoaG7c8eFrdDTI0QDHcghXU=";
+    })
+    (fetchFromGitHub {
+      name = "usearch";
+      owner = "unum-cloud";
+      repo = "usearch";
+      rev = "v2.26.0";
+      fetchSubmodules = true;
+      hash = "sha256-FsU/e8Aq+ARWV94c8MNJPL/edkde1Lj0cA3dOVrrm/0=";
+    })
+  ];
+}
diff --git a/pkgs/by-name/tr/tracy/tracy-0.15.nix b/pkgs/by-name/tr/tracy/tracy-0.15.nix
new file mode 100644
index 000000000000..266c912e17af
--- /dev/null
+++ b/pkgs/by-name/tr/tracy/tracy-0.15.nix
@@ -0,0 +1,90 @@
+{
+  fetchFromGitHub,
+
+  pugixml,
+  curl,
+  zstd,
+  nlohmann_json,
+  html-tidy,
+  python3,
+  pandoc,
+}:
+{
+  version = "0.15.0";
+  srcHash = "sha256-Jzlw1wXNQ/pYhIK+jN47SGCMPftdH4QoDrmh36++VXE=";
+  patches = [
+    ./allow-any-pandoc-version.patch
+  ];
+  extraNativeBuildInputs = [
+    python3
+    pandoc
+  ];
+  extraBuildInputs = [
+    pugixml
+    curl
+    zstd
+    nlohmann_json
+    html-tidy
+  ];
+  cpmSrcs = [
+    (fetchFromGitHub {
+      name = "ImGui";
+      owner = "ocornut";
+      repo = "imgui";
+      rev = "v1.93.0-docking";
+      hash = "sha256-NCD0li4ECPSFhhU0egSWMiYNBKSJDoB80rSOUiRAQ6c=";
+    })
+    (fetchFromGitHub {
+      name = "nfd";
+      owner = "btzy";
+      repo = "nativefiledialog-extended";
+      rev = "v1.4.1";
+      fetchSubmodules = true;
+      hash = "sha256-zyVosxjbW4lHT/SNFr0PbeY5conpn9hTfZkxn2kxDQE=";
+    })
+    (fetchFromGitHub {
+      name = "md4c";
+      owner = "mity";
+      repo = "md4c";
+      rev = "60e8065cfccd5d7ac561115f9a9bfbdf811f5cc9";
+      hash = "sha256-rYZQlk25Gken1Ba2m0l50UEXEdQKIZ93Bb8L2FV4tzU=";
+    })
+    (fetchFromGitHub {
+      name = "PPQSort";
+      owner = "GabTux";
+      repo = "PPQSort";
+      rev = "v1.0.6";
+      hash = "sha256-HgM+p2QGd9C8A8l/VaEB+cLFDrY2HU6mmXyTNh7xd0A=";
+    })
+    # Transitive from PPQSort
+    (fetchFromGitHub {
+      name = "PackageProject.cmake";
+      owner = "TheLartians";
+      repo = "PackageProject.cmake";
+      rev = "v1.11.1";
+      hash = "sha256-E7WZSYDlss5bidbiWL1uX41Oh6JxBRtfhYsFU19kzIw=";
+    })
+    (fetchFromGitHub {
+      name = "capstone";
+      owner = "capstone-engine";
+      repo = "capstone";
+      rev = "6.0.0-Alpha11";
+      hash = "sha256-ShiRgCDhzJB3/t/jeiWWa1IQgj254S7/8MGXjD+TUiM=";
+    })
+    (fetchFromGitHub {
+      name = "base64";
+      owner = "aklomp";
+      repo = "base64";
+      rev = "v0.5.2";
+      hash = "sha256-dIaNfQ/znpAdg0/vhVNTfoaG7c8eFrdDTI0QDHcghXU=";
+    })
+    (fetchFromGitHub {
+      name = "usearch";
+      owner = "unum-cloud";
+      repo = "usearch";
+      rev = "v2.26.4";
+      fetchSubmodules = true;
+      hash = "sha256-yKVe/LktTLxRvMHGKHw9Qr2EhYTlw440AT0rehUl9zU=";
+    })
+  ];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fac40eb76e03..b1d81a15dc94 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1770,6 +1770,8 @@ with pkgs;
     tracy_0_11
     tracy_0_12
     tracy_0_13
+    tracy_0_14
+    tracy_0_15
     ;
 
   inherit (callPackages ../by-name/so/solana-platform-tools/package-versions.nix { })
