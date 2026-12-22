From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cmake: reserve space for Swift install names on Darwin
Date: Tue, 22 Dec 2026 17:22:59 +0000
Message-ID: <606039.patch.5af712dcada3@nixpkgs.nixlore.dev>
In-Reply-To: <606039@nixpkgs.nixlore.dev>
References: <606039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606039/commits/5af712dcada3da1f97b6c32ef0804af7949ff3f1
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cm/cmake/package.nix           |  3 ++
 pkgs/by-name/cm/cmake/swift-headerpad.patch | 31 +++++++++++++++++++++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/cm/cmake/swift-headerpad.patch

diff --git a/pkgs/by-name/cm/cmake/package.nix b/pkgs/by-name/cm/cmake/package.nix
index 39110918fb8e..1263d5fc7b89 100644
--- a/pkgs/by-name/cm/cmake/package.nix
+++ b/pkgs/by-name/cm/cmake/package.nix
@@ -71,6 +71,9 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # Apply -headerpad_max_install_names for swift packages:
+    # https://gitlab.kitware.com/cmake/cmake/-/merge_requests/13070
+    ./swift-headerpad.patch
     (replaceVars ./darwin-binary-paths.patch {
       sw_vers = lib.getExe' darwin.DarwinTools "sw_vers";
       vm_stat = lib.getExe' darwin.system_cmds "vm_stat";
diff --git a/pkgs/by-name/cm/cmake/swift-headerpad.patch b/pkgs/by-name/cm/cmake/swift-headerpad.patch
new file mode 100644
index 000000000000..d20c6c373780
--- /dev/null
+++ b/pkgs/by-name/cm/cmake/swift-headerpad.patch
@@ -0,0 +1,31 @@
+diff --git a/Modules/Platform/Apple-Apple-Swift.cmake b/Modules/Platform/Apple-Apple-Swift.cmake
+index f8c376d5..d9226706 100644
+--- a/Modules/Platform/Apple-Apple-Swift.cmake
++++ b/Modules/Platform/Apple-Apple-Swift.cmake
+@@ -1,5 +1,17 @@
+ set(CMAKE_Swift_SYSROOT_FLAG "-sdk")
+ 
++# Leave room for install_name_tool to expand paths at install time.
++# Both swiftc and the Clang driver used by Xcode accept -Xlinker.
++foreach(type EXECUTABLE SHARED_LIBRARY SHARED_MODULE)
++  set(CMAKE_${type}_CREATE_Swift_FLAGS "-Xlinker -headerpad_max_install_names")
++endforeach()
++
++cmake_policy(GET CMP0210 _CMP0210)
++if(NOT _CMP0210 STREQUAL "NEW")
++  set(CMAKE_Swift_LINK_FLAGS "${CMAKE_EXECUTABLE_CREATE_Swift_FLAGS}")
++endif()
++unset(_CMP0210)
++
+ # Linker Selections
+ if("${CMAKE_GENERATOR}" STREQUAL Xcode)
+   # Xcode always uses clang to link, regardless of what the cmake link language
+@@ -13,7 +25,7 @@ else()
+   set(CMAKE_Swift_USING_LINKER_LLD "-use-ld=lld")
+   set(CMAKE_Swift_USING_LINKER_SYSTEM "-use-ld=ld")
+   set(CMAKE_SHARED_MODULE_LOADER_Swift_FLAG "-Xclang-linker -Wl,-bundle_loader,")
+-  set(CMAKE_SHARED_MODULE_CREATE_Swift_FLAGS "-Xlinker -bundle")
++  string(PREPEND CMAKE_SHARED_MODULE_CREATE_Swift_FLAGS "-Xlinker -bundle ")
+ endif()
+ 
+ set(CMAKE_Swift_LINK_MODE DRIVER)
