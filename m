From: "AhmedAmrNabil" <ahmedamr24680@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dbc-parser-cpp: fix pkg-config file and enable PIC
Date: Fri, 18 Sep 2026 12:34:47 +0000
Message-ID: <564576.patch.0dc4153124d7@nixpkgs.nixlore.dev>
In-Reply-To: <564576@nixpkgs.nixlore.dev>
References: <564576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564576/commits/0dc4153124d7f8a283fa4be0aafc27a120435d36
X-GitHub-Login: AhmedAmrNabil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dbc-parser-cpp/0001-fix-pkg-config-file.patch   | 13 ++++++++++++-
 pkgs/by-name/db/dbc-parser-cpp/package.nix          |  1 +
 2 files changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/db/dbc-parser-cpp/0001-fix-pkg-config-file.patch b/pkgs/by-name/db/dbc-parser-cpp/0001-fix-pkg-config-file.patch
index 8fc163f2893b..d78052e58ee8 100644
--- a/pkgs/by-name/db/dbc-parser-cpp/0001-fix-pkg-config-file.patch
+++ b/pkgs/by-name/db/dbc-parser-cpp/0001-fix-pkg-config-file.patch
@@ -1,3 +1,14 @@
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -3,6 +3,8 @@ cmake_minimum_required(VERSION 3.16)
+ # Keep this on one line for release checking
+ project(dbc VERSION 0.5.0 DESCRIPTION "C++ DBC Parser")
+ 
++include(GNUInstallDirs)
++
+ # -- PROJECT OPTIONS  -- #
+ option(DBC_ENABLE_TESTS "Enable Unittests" ON)
+ option(DBC_TEST_LOCALE_INDEPENDENCE "Used to deterime if the libary is locale agnostic when it comes to converting floats. You need `de_DE.UTF-8` locale installed for this testing." OFF)
 --- a/dbc.pc.in
 +++ b/dbc.pc.in
 @@ -1,7 +1,7 @@
@@ -9,4 +20,4 @@
 +libdir=@CMAKE_INSTALL_FULL_LIBDIR@
  
  Name: @PROJECT_NAME@
- Description: @CPACK_PACKAGE_DESCRIPTION_SUMMARY@
\ No newline at end of file
+ Description: @CPACK_PACKAGE_DESCRIPTION_SUMMARY@
diff --git a/pkgs/by-name/db/dbc-parser-cpp/package.nix b/pkgs/by-name/db/dbc-parser-cpp/package.nix
index 261dc614fc5f..daa40f5c3f3e 100644
--- a/pkgs/by-name/db/dbc-parser-cpp/package.nix
+++ b/pkgs/by-name/db/dbc-parser-cpp/package.nix
@@ -41,6 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   cmakeFlags = [
+    (lib.cmakeBool "CMAKE_POSITION_INDEPENDENT_CODE" true)
     (lib.cmakeBool "DBC_ENABLE_TESTS" finalAttrs.finalPackage.doCheck)
     # Cmake test file doesn't check for system installed Catch2 and directly uses FetchContent to download Catch2
     (lib.cmakeFeature "FETCHCONTENT_TRY_FIND_PACKAGE_MODE" "ALWAYS")
