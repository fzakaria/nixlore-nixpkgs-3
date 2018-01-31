From: "Alexander Krupenkin" <mail@akru.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] solc: enable shared libs
Date: Wed, 31 Jan 2018 04:54:15 +0000
Message-ID: <34441.patch.9105baccfd81@nixpkgs.nixlore.dev>
In-Reply-To: <34441@nixpkgs.nixlore.dev>
References: <34441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34441/commits/9105baccfd81d1b241234a11846366b8442da843
X-GitHub-Login: akru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/solc/default.nix   | 16 +++--
 .../compilers/solc/shared_install.patch       | 58 +++++++++++++++++++
 2 files changed, 68 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/development/compilers/solc/shared_install.patch

diff --git a/pkgs/development/compilers/solc/default.nix b/pkgs/development/compilers/solc/default.nix
index cd8c839cf4fe..402d72d17c6c 100644
--- a/pkgs/development/compilers/solc/default.nix
+++ b/pkgs/development/compilers/solc/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchzip, fetchgit, boost, cmake, z3 }:
+{ stdenv, fetchzip, fetchFromGitHub, boost, cmake, z3 }:
 
 let
   version = "0.4.19";
@@ -14,13 +14,15 @@ in
 stdenv.mkDerivation {
   name = "solc-${version}";
 
-  # Cannot use `fetchFromGitHub' because of submodules
-  src = fetchgit {
-    url = "https://github.com/ethereum/solidity";
+  src = fetchFromGitHub {
+    owner = "ethereum";
+    repo = "solidity";
     inherit rev sha256;
   };
 
-  patchPhase = ''
+  patches = [ ./shared_install.patch ];
+
+  postPatch = ''
     echo >commit_hash.txt '${rev}'
     echo >prerelease.txt
     substituteInPlace cmake/jsoncpp.cmake \
@@ -30,12 +32,14 @@ stdenv.mkDerivation {
   '';
 
   cmakeFlags = [
-    "-DBoost_USE_STATIC_LIBS=OFF"
+    "-DBoost_USE_STATIC_LIBS=OFF -DTESTS=OFF -DBUILD_SHARED_LIBS=ON"
   ];
 
   nativeBuildInputs = [ cmake ];
   buildInputs = [ boost z3 ];
 
+  outputs = [ "out" "dev" ];
+
   meta = {
     description = "Compiler for Ethereum smart contract language Solidity";
     longDescription = "This package also includes `lllc', the LLL compiler.";
diff --git a/pkgs/development/compilers/solc/shared_install.patch b/pkgs/development/compilers/solc/shared_install.patch
new file mode 100644
index 000000000000..3642af669ff8
--- /dev/null
+++ b/pkgs/development/compilers/solc/shared_install.patch
@@ -0,0 +1,58 @@
+diff --git a/libdevcore/CMakeLists.txt b/libdevcore/CMakeLists.txt
+index a1c4c2d3..60b23778 100644
+--- a/libdevcore/CMakeLists.txt
++++ b/libdevcore/CMakeLists.txt
+@@ -6,3 +6,5 @@ target_link_libraries(devcore PRIVATE ${Boost_FILESYSTEM_LIBRARIES} ${Boost_REGE
+ target_include_directories(devcore SYSTEM PUBLIC ${Boost_INCLUDE_DIRS})
+ target_include_directories(devcore PUBLIC "${CMAKE_SOURCE_DIR}")
+ add_dependencies(devcore solidity_BuildInfo.h)
++install(TARGETS devcore LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR})
++install(FILES ${headers} DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}/devcore)
+diff --git a/libevmasm/CMakeLists.txt b/libevmasm/CMakeLists.txt
+index cfd59dff..c54e4589 100644
+--- a/libevmasm/CMakeLists.txt
++++ b/libevmasm/CMakeLists.txt
+@@ -3,3 +3,5 @@ file(GLOB headers "*.h")
+ 
+ add_library(evmasm ${sources} ${headers})
+ target_link_libraries(evmasm PUBLIC jsoncpp devcore)
++install(TARGETS evmasm LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR})
++install(FILES ${headers} DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}/evmasm)
+diff --git a/libsolidity/CMakeLists.txt b/libsolidity/CMakeLists.txt
+index 99612c40..fb937fb1 100644
+--- a/libsolidity/CMakeLists.txt
++++ b/libsolidity/CMakeLists.txt
+@@ -13,8 +13,10 @@ else()
+ endif()
+ 
+ add_library(solidity ${sources} ${headers})
+-target_link_libraries(solidity PUBLIC evmasm devcore)
++target_link_libraries(solidity PUBLIC evmasm devcore ${Boost_FILESYSTEM_LIBRARY} ${Boost_SYSTEM_LIBRARY})
++install(TARGETS solidity LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR})
++install(FILES ${headers} DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}/solidity)
+ 
+ if (${Z3_FOUND})
+   target_link_libraries(solidity PUBLIC ${Z3_LIBRARY})
+-endif()
+\ No newline at end of file
++endif()
+diff --git a/lllc/CMakeLists.txt b/lllc/CMakeLists.txt
+index 7bebd0b1..da5a91a3 100644
+--- a/lllc/CMakeLists.txt
++++ b/lllc/CMakeLists.txt
+@@ -1,3 +1,4 @@
+ add_executable(lllc main.cpp)
+ target_link_libraries(lllc PRIVATE lll)
++install(TARGETS lllc DESTINATION "${CMAKE_INSTALL_BINDIR}")
+ 
+diff --git a/solc/CMakeLists.txt b/solc/CMakeLists.txt
+index 656b27c3..f1541aee 100644
+--- a/solc/CMakeLists.txt
++++ b/solc/CMakeLists.txt
+@@ -28,4 +28,4 @@ if(SOLC_LINK_STATIC AND UNIX AND NOT APPLE)
+ 		LINK_SEARCH_START_STATIC ON
+ 		LINK_SEARCH_END_STATIC ON
+ 	)
+-endif()
+\ No newline at end of file
++endif()
