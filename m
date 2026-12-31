From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_nchat:_5.20.39_=E2=86=92_5.21.36?=
Date: Thu, 31 Dec 2026 06:09:49 +0000
Message-ID: <609715.patch.578ef70c4b1a@nixpkgs.nixlore.dev>
In-Reply-To: <609715@nixpkgs.nixlore.dev>
References: <609715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609715/commits/578ef70c4b1a4f97ea78b9d55ca486029f252748
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nc/nchat/fix-darwin.patch    | 10 +++++-----
 pkgs/by-name/nc/nchat/go-libs-build.patch | 18 +++++++++---------
 pkgs/by-name/nc/nchat/package.nix         |  6 +++---
 3 files changed, 17 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/nc/nchat/fix-darwin.patch b/pkgs/by-name/nc/nchat/fix-darwin.patch
index d5acedafba5d..6cd7bd838997 100644
--- a/pkgs/by-name/nc/nchat/fix-darwin.patch
+++ b/pkgs/by-name/nc/nchat/fix-darwin.patch
@@ -1,8 +1,8 @@
-diff --git c/CMakeLists.txt i/CMakeLists.txt
-index bc227885..143382b3 100644
---- c/CMakeLists.txt
-+++ i/CMakeLists.txt
-@@ -30,91 +30,6 @@ endif()
+diff --git i/CMakeLists.txt w/CMakeLists.txt
+index a66c5b65..f41d976f 100644
+--- i/CMakeLists.txt
++++ w/CMakeLists.txt
+@@ -82,91 +82,6 @@ message(STATUS "Build git branch: ${NCHAT_BUILD_GIT_BRANCH}")
  # Platform specifics
  if (${CMAKE_SYSTEM_NAME} MATCHES "Darwin")
    add_definitions(-D_XOPEN_SOURCE_EXTENDED)
diff --git a/pkgs/by-name/nc/nchat/go-libs-build.patch b/pkgs/by-name/nc/nchat/go-libs-build.patch
index dd18ee61ad5c..2a1cbd46d2be 100644
--- a/pkgs/by-name/nc/nchat/go-libs-build.patch
+++ b/pkgs/by-name/nc/nchat/go-libs-build.patch
@@ -1,8 +1,8 @@
 diff --git c/CMakeLists.txt i/CMakeLists.txt
-index a7bb124..c64a319 100644
+index a66c5b65..ba58e32c 100644
 --- c/CMakeLists.txt
 +++ i/CMakeLists.txt
-@@ -281,10 +281,6 @@ message(STATUS "Combined Go library: ${HAS_COMBINED_GOLIB}")
+@@ -299,10 +299,6 @@ message(STATUS "Combined Go library: ${HAS_COMBINED_GOLIB}")
  
  # Check Golang version for whatsmeow minimum requirement
  set(GO_VERSION_MIN 1.23)
@@ -14,19 +14,19 @@ index a7bb124..c64a319 100644
  # Check Little/Big Endian for tdlib requirement
  test_big_endian(IS_BIG_ENDIAN)
 diff --git c/lib/tgchat/ext/td/CMakeLists.txt i/lib/tgchat/ext/td/CMakeLists.txt
-index e54124c..28ff754 100644
+index 1356f6ee..bf196933 100644
 --- c/lib/tgchat/ext/td/CMakeLists.txt
 +++ i/lib/tgchat/ext/td/CMakeLists.txt
-@@ -140,7 +140,6 @@ if (CLANG OR GCC)
+@@ -143,7 +143,6 @@ endif()
+ set(TD_GIT_COMMIT_HASH "" CACHE STRING "If set and not empty, override Git commit hash with the provided string.")
+ if (NOT TD_GIT_COMMIT_HASH)
+   include(GetGitRevisionDescription)
+-  get_git_head_revision(TD_GIT_REFSPEC TD_GIT_COMMIT_HASH)
  endif()
- 
- include(GetGitRevisionDescription)
--get_git_head_revision(TD_GIT_REFSPEC TD_GIT_COMMIT_HASH)
  message(STATUS "Git state: ${TD_GIT_COMMIT_HASH}")
  
- configure_file("${CMAKE_CURRENT_SOURCE_DIR}/td/telegram/GitCommitHash.cpp.in" "${CMAKE_CURRENT_BINARY_DIR}/td/telegram/GitCommitHash.cpp" @ONLY)
 diff --git c/lib/wmchat/CMakeLists.txt i/lib/wmchat/CMakeLists.txt
-index e6e43d6..090a9f5 100644
+index e6e43d65..090a9f58 100644
 --- c/lib/wmchat/CMakeLists.txt
 +++ i/lib/wmchat/CMakeLists.txt
 @@ -20,15 +20,8 @@ install(TARGETS wmchat DESTINATION ${CMAKE_INSTALL_LIBDIR})
diff --git a/pkgs/by-name/nc/nchat/package.nix b/pkgs/by-name/nc/nchat/package.nix
index ea31076ebeac..30b3c1e63f5b 100644
--- a/pkgs/by-name/nc/nchat/package.nix
+++ b/pkgs/by-name/nc/nchat/package.nix
@@ -18,13 +18,13 @@
 }:
 
 let
-  version = "5.20.39";
+  version = "5.21.36";
 
   src = fetchFromGitHub {
     owner = "d99kris";
     repo = "nchat";
     tag = "v${version}";
-    hash = "sha256-WLNvqmH5VpZJYnMtUPOUdPUGcXnHT6UtBQdnntZIe8I=";
+    hash = "sha256-qIqoiIz2DV9hPAKb6PW7P5vlO1yUwU5Y4iClhU6gMvA=";
   };
 
   libcgowm = buildGoModule {
@@ -32,7 +32,7 @@ let
     inherit version src;
 
     sourceRoot = "${src.name}/lib/wmchat/go";
-    vendorHash = "sha256-g5rmgic3QwPBUcg9T9TzGMwilDn5cPms6jAej8y+V3s=";
+    vendorHash = "sha256-QpSunh0PxLXTg+6TXIV7t2kzff895v99WUtnZqMMCDA=";
 
     buildPhase = ''
       runHook preBuild
