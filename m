From: "Alexander Krupenkin" <mail@akru.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] solc: headers install fix
Date: Wed, 31 Jan 2018 04:54:16 +0000
Message-ID: <34441.patch.e9c392983e0a@nixpkgs.nixlore.dev>
In-Reply-To: <34441@nixpkgs.nixlore.dev>
References: <34441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34441/commits/e9c392983e0a3f0075bdc37c3716665a8166655b
X-GitHub-Login: akru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/solc/shared_install.patch       | 48 +++++++++++++++----
 1 file changed, 39 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/compilers/solc/shared_install.patch b/pkgs/development/compilers/solc/shared_install.patch
index 3642af669ff8..e7657a014a20 100644
--- a/pkgs/development/compilers/solc/shared_install.patch
+++ b/pkgs/development/compilers/solc/shared_install.patch
@@ -1,35 +1,65 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 24bea3b3..dfefd009 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -45,6 +45,19 @@ add_subdirectory(libevmasm)
+ add_subdirectory(libsolidity)
+ add_subdirectory(solc)
+ 
++install(DIRECTORY libsolidity/
++        DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}/libsolidity
++        FILES_MATCHING PATTERN "*.h")
++install(DIRECTORY libevmasm/
++        DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}/libevmasm
++        FILES_MATCHING PATTERN "*.h")
++install(DIRECTORY libdevcore/
++        DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}/libdevcore
++        FILES_MATCHING PATTERN "*.h")
++install(DIRECTORY liblll/
++        DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}/liblll
++        FILES_MATCHING PATTERN "*.h")
++
+ if (NOT EMSCRIPTEN)
+ 	add_subdirectory(liblll)
+ 	add_subdirectory(lllc)
 diff --git a/libdevcore/CMakeLists.txt b/libdevcore/CMakeLists.txt
-index a1c4c2d3..60b23778 100644
+index a1c4c2d3..e76fa2f3 100644
 --- a/libdevcore/CMakeLists.txt
 +++ b/libdevcore/CMakeLists.txt
-@@ -6,3 +6,5 @@ target_link_libraries(devcore PRIVATE ${Boost_FILESYSTEM_LIBRARIES} ${Boost_REGE
+@@ -6,3 +6,4 @@ target_link_libraries(devcore PRIVATE ${Boost_FILESYSTEM_LIBRARIES} ${Boost_REGE
  target_include_directories(devcore SYSTEM PUBLIC ${Boost_INCLUDE_DIRS})
  target_include_directories(devcore PUBLIC "${CMAKE_SOURCE_DIR}")
  add_dependencies(devcore solidity_BuildInfo.h)
 +install(TARGETS devcore LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR})
-+install(FILES ${headers} DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}/devcore)
 diff --git a/libevmasm/CMakeLists.txt b/libevmasm/CMakeLists.txt
-index cfd59dff..c54e4589 100644
+index cfd59dff..c9fb1a7f 100644
 --- a/libevmasm/CMakeLists.txt
 +++ b/libevmasm/CMakeLists.txt
-@@ -3,3 +3,5 @@ file(GLOB headers "*.h")
+@@ -3,3 +3,4 @@ file(GLOB headers "*.h")
  
  add_library(evmasm ${sources} ${headers})
  target_link_libraries(evmasm PUBLIC jsoncpp devcore)
 +install(TARGETS evmasm LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR})
-+install(FILES ${headers} DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}/evmasm)
+diff --git a/liblll/CMakeLists.txt b/liblll/CMakeLists.txt
+index 4cdc073a..b61f03c7 100644
+--- a/liblll/CMakeLists.txt
++++ b/liblll/CMakeLists.txt
+@@ -3,3 +3,4 @@ file(GLOB headers "*.h")
+ 
+ add_library(lll ${sources} ${headers})
+ target_link_libraries(lll PUBLIC evmasm devcore)
++install(TARGETS lll LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR})
 diff --git a/libsolidity/CMakeLists.txt b/libsolidity/CMakeLists.txt
-index 99612c40..fb937fb1 100644
+index 99612c40..e5698d60 100644
 --- a/libsolidity/CMakeLists.txt
 +++ b/libsolidity/CMakeLists.txt
-@@ -13,8 +13,10 @@ else()
+@@ -13,8 +13,9 @@ else()
  endif()
  
  add_library(solidity ${sources} ${headers})
 -target_link_libraries(solidity PUBLIC evmasm devcore)
 +target_link_libraries(solidity PUBLIC evmasm devcore ${Boost_FILESYSTEM_LIBRARY} ${Boost_SYSTEM_LIBRARY})
 +install(TARGETS solidity LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR})
-+install(FILES ${headers} DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}/solidity)
  
  if (${Z3_FOUND})
    target_link_libraries(solidity PUBLIC ${Z3_LIBRARY})
