From: "David McFarland" <corngood@corngood.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dotnetCorePackages.dotnet_11.vmr: fix link order of libunwind
Date: Mon, 21 Dec 2026 20:43:18 +0000
Message-ID: <605703.patch.2bcb20839bc1@nixpkgs.nixlore.dev>
In-Reply-To: <605703@nixpkgs.nixlore.dev>
References: <605703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605703/commits/2bcb20839bc12b7623d0d21907f787837b5dea5a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: #563805
(cherry picked from commit 0f709a579b56201b0bb54007e807a2e5ade93b36)
---
 ...ix-coreclrpal-link-order-in-mscordac.patch | 45 +++++++++++++++++++
 .../compilers/dotnet/source/vmr.nix           |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/compilers/dotnet/source/Fix-coreclrpal-link-order-in-mscordac.patch

diff --git a/pkgs/development/compilers/dotnet/source/Fix-coreclrpal-link-order-in-mscordac.patch b/pkgs/development/compilers/dotnet/source/Fix-coreclrpal-link-order-in-mscordac.patch
new file mode 100644
index 000000000000..c1685dce27ce
--- /dev/null
+++ b/pkgs/development/compilers/dotnet/source/Fix-coreclrpal-link-order-in-mscordac.patch
@@ -0,0 +1,45 @@
+From 3becdd3f8fd3db6d4981100c93ad8cd419624a11 Mon Sep 17 00:00:00 2001
+From: David McFarland <corngood@gmail.com>
+Date: Wed, 13 Aug 2025 16:03:41 -0300
+Subject: [PATCH] Fix coreclrpal link order in mscordac
+
+_Ux86_64_step is used in libcoreclrpal_dac, but defined in libcoreclrpal
+
+Fixes: #118695
+---
+ src/runtime/src/coreclr/dlls/mscordac/CMakeLists.txt | 12 ++++++------
+ 1 file changed, 6 insertions(+), 6 deletions(-)
+
+diff --git a/src/runtime/src/coreclr/dlls/mscordac/CMakeLists.txt b/src/runtime/src/coreclr/dlls/mscordac/CMakeLists.txt
+index 78a473a1532..dc86b607394 100644
+--- a/src/runtime/src/coreclr/dlls/mscordac/CMakeLists.txt
++++ b/src/runtime/src/coreclr/dlls/mscordac/CMakeLists.txt
+@@ -143,6 +143,12 @@ set(COREDAC_LIBRARIES
+     utilcode_dac
+ )
+ 
++if (CLR_CMAKE_HOST_UNIX)
++    list(APPEND COREDAC_LIBRARIES
++        coreclrpal_dac
++    )
++endif (CLR_CMAKE_HOST_UNIX)
++
+ if(CLR_CMAKE_HOST_WIN32)
+     # mscordac.def should be generated before mscordaccore.dll is built
+     add_dependencies(mscordaccore mscordaccore_def)
+@@ -191,12 +197,6 @@ if(CLR_CMAKE_HOST_WIN32 AND CLR_CMAKE_TARGET_UNIX)
+     )
+ endif(CLR_CMAKE_HOST_WIN32 AND CLR_CMAKE_TARGET_UNIX)
+ 
+-if (CLR_CMAKE_HOST_UNIX)
+-    list(APPEND COREDAC_LIBRARIES
+-        coreclrpal_dac
+-    )
+-endif (CLR_CMAKE_HOST_UNIX)
+-
+ target_link_libraries(mscordaccore PRIVATE ${COREDAC_LIBRARIES})
+ 
+ esrp_sign(mscordaccore)
+-- 
+2.56.1
+
diff --git a/pkgs/development/compilers/dotnet/source/vmr.nix b/pkgs/development/compilers/dotnet/source/vmr.nix
index 111368dc095a..cb2a0608fa50 100644
--- a/pkgs/development/compilers/dotnet/source/vmr.nix
+++ b/pkgs/development/compilers/dotnet/source/vmr.nix
@@ -177,6 +177,8 @@ stdenv.mkDerivation {
     ++ lib.optionals (lib.versionAtLeast version "11") (
       [
         ./Prefer-DOTNET_ROOT-over-directory-traversal-when-fin.2.patch
+        # https://github.com/dotnet/runtime/issues/139522
+        ./Fix-coreclrpal-link-order-in-mscordac.patch
       ]
       ++ lib.optional isDarwin ./fix-cmake-darwin.patch
     );
