From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dcm2niix: 1.0.20250506 -> 1.0.20261029
Date: Thu, 17 Dec 2026 19:07:34 +0000
Message-ID: <603890.patch.50eabe9ee916@nixpkgs.nixlore.dev>
In-Reply-To: <603890@nixpkgs.nixlore.dev>
References: <603890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603890/commits/50eabe9ee916538943be8d6f096ea53406c0e0c8
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dc/dcm2niix/dont-fetch-external-libs.patch   | 16 +++++++++-------
 pkgs/by-name/dc/dcm2niix/package.nix             |  4 ++--
 2 files changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/dc/dcm2niix/dont-fetch-external-libs.patch b/pkgs/by-name/dc/dcm2niix/dont-fetch-external-libs.patch
index a8f97b434fc7..49ae0a43021e 100644
--- a/pkgs/by-name/dc/dcm2niix/dont-fetch-external-libs.patch
+++ b/pkgs/by-name/dc/dcm2niix/dont-fetch-external-libs.patch
@@ -1,25 +1,27 @@
 diff --git a/SuperBuild/External-CLOUDFLARE-ZLIB.cmake b/SuperBuild/External-CLOUDFLARE-ZLIB.cmake
-index 9f064eb..fe74df5 100644
+index 99fb5ac..c820a57 100644
 --- a/SuperBuild/External-CLOUDFLARE-ZLIB.cmake
 +++ b/SuperBuild/External-CLOUDFLARE-ZLIB.cmake
-@@ -1,8 +1,5 @@
--set(CLOUDFLARE_BRANCH gcc.amd64) # Cloudflare zlib branch
--
+@@ -2,8 +2,7 @@ set(CLOUDFLARE_TAG 7d9d0b20249fd459c69e4b98bc569b7157f3018c) # gcc.amd64 snapsho
+
  ExternalProject_Add(zlib
+     LIST_SEPARATOR "|"
 -    GIT_REPOSITORY "https://github.com/ningfei/zlib.git"
--    GIT_TAG "${CLOUDFLARE_BRANCH}"
+-    GIT_TAG "${CLOUDFLARE_TAG}"
 +    URL file://@cloudflareZlib@
      SOURCE_DIR cloudflare-zlib
      BINARY_DIR cloudflare-zlib-build
      CMAKE_ARGS
 diff --git a/SuperBuild/SuperBuild.cmake b/SuperBuild/SuperBuild.cmake
-index 2a0a956..81354a7 100644
+index c798e28..cb3c11e 100644
 --- a/SuperBuild/SuperBuild.cmake
 +++ b/SuperBuild/SuperBuild.cmake
-@@ -1,6 +1,1 @@
+@@ -1,8 +1,3 @@
 -# Check if git exists
 -find_package(Git)
 -if(NOT GIT_FOUND)
 -    message(FATAL_ERROR "Cannot find Git. Git is required for Superbuild")
 -endif()
  
+ include(${CMAKE_SOURCE_DIR}/cmake/dcm2niixInitializeBuildType.cmake)
+ 
diff --git a/pkgs/by-name/dc/dcm2niix/package.nix b/pkgs/by-name/dc/dcm2niix/package.nix
index d6174316fd2f..eb9f2933bd1f 100644
--- a/pkgs/by-name/dc/dcm2niix/package.nix
+++ b/pkgs/by-name/dc/dcm2niix/package.nix
@@ -26,14 +26,14 @@ let
   };
 in
 stdenv.mkDerivation (finalAttrs: {
-  version = "1.0.20250506";
+  version = "1.0.20261029";
   pname = "dcm2niix";
 
   src = fetchFromGitHub {
     owner = "rordenlab";
     repo = "dcm2niix";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KtUWrm3Nq3khDxpaQ4W57y+h/gPeEMwfzBv4XYkAhoA=";
+    hash = "sha256-VW31cxGfhUm2m0zgMMeT09gNFjxF1RxmXloG9cDFQXI=";
   };
 
   patches = lib.optionals withCloudflareZlib [
