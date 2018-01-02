From: "Hamish Mackenzie" <Hamish.K.Mackenzie@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] webkitgtk: Fix webkitgtk for macOS
Date: Tue, 02 Jan 2018 01:06:17 +0000
Message-ID: <33307.patch.e15189b7b36b@nixpkgs.nixlore.dev>
In-Reply-To: <33307@nixpkgs.nixlore.dev>
References: <33307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33307/commits/e15189b7b36b496e259f72bccbca1c56a91ade6e
X-GitHub-Login: hamishmack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/webkitgtk/2.18.nix | 25 ++++----
 .../libraries/webkitgtk/PR-157554.patch       | 33 ----------
 .../libraries/webkitgtk/PR-157574.patch       | 62 -------------------
 .../libraries/webkitgtk/bmalloc-mac.patch     | 25 ++++++++
 4 files changed, 38 insertions(+), 107 deletions(-)
 delete mode 100644 pkgs/development/libraries/webkitgtk/PR-157554.patch
 delete mode 100644 pkgs/development/libraries/webkitgtk/PR-157574.patch
 create mode 100644 pkgs/development/libraries/webkitgtk/bmalloc-mac.patch

diff --git a/pkgs/development/libraries/webkitgtk/2.18.nix b/pkgs/development/libraries/webkitgtk/2.18.nix
index 1899234fc560..fac61262e624 100644
--- a/pkgs/development/libraries/webkitgtk/2.18.nix
+++ b/pkgs/development/libraries/webkitgtk/2.18.nix
@@ -26,19 +26,22 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ ];
   };
 
+  postPatch = optionalString stdenv.isDarwin ''
+    sed -i 's/^target_link_libraries(webkit2gtkinjectedbundle WebKit2*/\0 WebCore/' \
+        Source/WebKit/PlatformGTK.cmake
+  '';
+
   postConfigure = optionalString stdenv.isDarwin ''
-    substituteInPlace Source/WebKit2/CMakeFiles/WebKit2.dir/link.txt \
+    substituteInPlace Source/WebKit/CMakeFiles/WebKit2.dir/link.txt \
         --replace "../../lib/libWTFGTK.a" ""
-    substituteInPlace Source/JavaScriptCore/CMakeFiles/JavaScriptCore.dir/link.txt \
-        --replace "../../lib/libbmalloc.a" ""
     sed -i "s|[\./]*\.\./lib/lib[^\.]*\.a||g" \
         Source/JavaScriptCore/CMakeFiles/LLIntOffsetsExtractor.dir/link.txt \
         Source/JavaScriptCore/shell/CMakeFiles/jsc.dir/link.txt \
         Source/JavaScriptCore/shell/CMakeFiles/testb3.dir/link.txt \
-        Source/WebKit2/CMakeFiles/DatabaseProcess.dir/link.txt \
-        Source/WebKit2/CMakeFiles/NetworkProcess.dir/link.txt \
-        Source/WebKit2/CMakeFiles/webkit2gtkinjectedbundle.dir/link.txt \
-        Source/WebKit2/CMakeFiles/WebProcess.dir/link.txt
+        Source/WebKit/CMakeFiles/StorageProcess.dir/link.txt \
+        Source/WebKit/CMakeFiles/NetworkProcess.dir/link.txt \
+        Source/WebKit/CMakeFiles/webkit2gtkinjectedbundle.dir/link.txt \
+        Source/WebKit/CMakeFiles/WebProcess.dir/link.txt
     substituteInPlace Source/JavaScriptCore/CMakeFiles/JavaScriptCore.dir/link.txt \
         --replace "../../lib/libWTFGTK.a" "-Wl,-all_load ../../lib/libWTFGTK.a"
   '';
@@ -54,8 +57,7 @@ stdenv.mkDerivation rec {
      ++ optionals stdenv.isDarwin [
     ./PR-152650-2.patch
     ./PR-153138.patch
-    ./PR-157554.patch
-    ./PR-157574.patch
+    ./bmalloc-mac.patch
   ];
 
   cmakeFlags = [
@@ -65,7 +67,6 @@ stdenv.mkDerivation rec {
   ++ optional (!enableGtk2Plugins) "-DENABLE_PLUGIN_PROCESS_GTK2=OFF"
   ++ optional stdenv.isLinux "-DENABLE_GLES2=ON"
   ++ optionals stdenv.isDarwin [
-  "-DUSE_SYSTEM_MALLOC=ON"
   "-DUSE_ACCELERATE=0"
   "-DENABLE_INTROSPECTION=ON"
   "-DENABLE_MINIBROWSER=OFF"
@@ -89,12 +90,12 @@ stdenv.mkDerivation rec {
   buildInputs = libintlOrEmpty ++ [
     libwebp enchant libnotify gnutls pcre nettle libidn
     libxml2 libsecret libxslt harfbuzz libpthreadstubs libtasn1 p11_kit
-    sqlite gst-plugins-base gst-plugins-bad libxkbcommon epoxy at_spi2_core
+    sqlite gst-plugins-base libxkbcommon epoxy at_spi2_core
   ] ++ optional enableGeoLocation geoclue2
     ++ optional enableGtk2Plugins gtk2
     ++ (with xlibs; [ libXdmcp libXt libXtst ])
     ++ optionals stdenv.isDarwin [ libedit readline mesa ]
-    ++ optional stdenv.isLinux wayland;
+    ++ optionals stdenv.isLinux [ wayland gst-plugins-bad ];
 
   propagatedBuildInputs = [
     libsoup gtk3
diff --git a/pkgs/development/libraries/webkitgtk/PR-157554.patch b/pkgs/development/libraries/webkitgtk/PR-157554.patch
deleted file mode 100644
index 615e805c92ce..000000000000
--- a/pkgs/development/libraries/webkitgtk/PR-157554.patch
+++ /dev/null
@@ -1,33 +0,0 @@
-https://bugs.webkit.org/show_bug.cgi?id=157554
-
---- a/Source/WTF/wtf/OSRandomSource.cpp
-+++ b/Source/WTF/wtf/OSRandomSource.cpp
-@@ -29,7 +29,7 @@
- #include <stdint.h>
- #include <stdlib.h>
- 
--#if !OS(DARWIN) && OS(UNIX)
-+#if OS(UNIX) && !(OS(DARWIN) && __MAC_OS_X_VERSION_MIN_REQUIRED >= 1070)
- #include <errno.h>
- #include <fcntl.h>
- #include <unistd.h>
-@@ -46,7 +46,7 @@
- 
- namespace WTF {
- 
--#if !OS(DARWIN) && OS(UNIX)
-+#if OS(UNIX) && !(OS(DARWIN) && __MAC_OS_X_VERSION_MIN_REQUIRED >= 1070)
- NEVER_INLINE NO_RETURN_DUE_TO_CRASH static void crashUnableToOpenURandom()
- {
-     CRASH();
-@@ -60,8 +56,8 @@ NEVER_INLINE NO_RETURN_DUE_TO_CRASH static void crashUnableToReadFromURandom()
-     
- void cryptographicallyRandomValuesFromOS(unsigned char* buffer, size_t length)
- {
--#if OS(DARWIN)
--    RELEASE_ASSERT(!CCRandomCopyBytes(kCCRandomDefault, buffer, length));
-+#if OS(DARWIN) && __MAC_OS_X_VERSION_MIN_REQUIRED >= 1070
-+    return arc4random_buf(buffer, length);
- #elif OS(UNIX)
-     int fd = open("/dev/urandom", O_RDONLY, 0);
-     if (fd < 0)
diff --git a/pkgs/development/libraries/webkitgtk/PR-157574.patch b/pkgs/development/libraries/webkitgtk/PR-157574.patch
deleted file mode 100644
index d9b0795afa5b..000000000000
--- a/pkgs/development/libraries/webkitgtk/PR-157574.patch
+++ /dev/null
@@ -1,62 +0,0 @@
-diff --git a/Source/JavaScriptCore/API/WebKitAvailability.h b/Source/JavaScriptCore/API/WebKitAvailability.h
-index ab53183..1310dec 100644
---- a/Source/JavaScriptCore/API/WebKitAvailability.h
-+++ b/Source/JavaScriptCore/API/WebKitAvailability.h
-@@ -27,57 +27,12 @@
- #define __WebKitAvailability__
- 
- #if defined(__APPLE__)
--
--#include <AvailabilityMacros.h>
- #include <CoreFoundation/CoreFoundation.h>
--
--#if !TARGET_OS_IPHONE && __MAC_OS_X_VERSION_MIN_REQUIRED < 101100
--/* To support availability macros that mention newer OS X versions when building on older OS X versions,
--   we provide our own definitions of the underlying macros that the availability macros expand to. We're
--   free to expand the macros as no-ops since frameworks built on older OS X versions only ship bundled with
--   an application rather than as part of the system.
--*/
--
--#ifndef __NSi_10_10 // Building from trunk rather than SDK.
--#define __NSi_10_10 introduced=10.0 // Use 10.0 to indicate that everything is available.
--#endif
--
--#ifndef __NSi_10_11 // Building from trunk rather than SDK.
--#define __NSi_10_11 introduced=10.0 // Use 10.0 to indicate that everything is available.
--#endif
--
--#ifndef __NSi_10_12 // Building from trunk rather than SDK.
--#define __NSi_10_12 introduced=10.0 // Use 10.0 to indicate that everything is available.
--#endif
--
--#ifndef __AVAILABILITY_INTERNAL__MAC_10_9
--#define __AVAILABILITY_INTERNAL__MAC_10_9
--#endif
--
--#ifndef __AVAILABILITY_INTERNAL__MAC_10_10
--#define __AVAILABILITY_INTERNAL__MAC_10_10
- #endif
- 
--#ifndef AVAILABLE_MAC_OS_X_VERSION_10_9_AND_LATER
--#define AVAILABLE_MAC_OS_X_VERSION_10_9_AND_LATER
--#endif
--
--#ifndef AVAILABLE_MAC_OS_X_VERSION_10_10_AND_LATER
--#define AVAILABLE_MAC_OS_X_VERSION_10_10_AND_LATER
--#endif
--
--#endif /* __MAC_OS_X_VERSION_MIN_REQUIRED <= 101100 */
--
--#if defined(BUILDING_GTK__)
- #undef CF_AVAILABLE
- #define CF_AVAILABLE(_mac, _ios)
- #undef CF_ENUM_AVAILABLE
- #define CF_ENUM_AVAILABLE(_mac, _ios)
--#endif
--
--#else
--#define CF_AVAILABLE(_mac, _ios)
--#define CF_ENUM_AVAILABLE(_mac, _ios)
--#endif
- 
- #endif /* __WebKitAvailability__ */
diff --git a/pkgs/development/libraries/webkitgtk/bmalloc-mac.patch b/pkgs/development/libraries/webkitgtk/bmalloc-mac.patch
new file mode 100644
index 000000000000..7541e65431dd
--- /dev/null
+++ b/pkgs/development/libraries/webkitgtk/bmalloc-mac.patch
@@ -0,0 +1,25 @@
+diff -ru webkitgtk-2.18.2.orig/Source/WTF/wtf/Platform.h webkitgtk-2.18.2/Source/WTF/wtf/Platform.h
+--- webkitgtk-2.18.2.orig/Source/WTF/wtf/Platform.h	2017-11-06 02:16:22.000000000 +1300
++++ webkitgtk-2.18.2/Source/WTF/wtf/Platform.h	2017-11-06 03:01:33.000000000 +1300
+@@ -659,7 +659,7 @@
+ #define HAVE_READLINE 1
+ #define HAVE_SYS_TIMEB_H 1
+ 
+-#if __has_include(<mach/mach_exc.defs>) && !(PLATFORM(WATCHOS) || PLATFORM(APPLETV))
++#if __has_include(<mach/mach_exc.defs>) && !(PLATFORM(WATCHOS) || PLATFORM(APPLETV) || PLATFORM(GTK))
+ #define HAVE_MACH_EXCEPTIONS 1
+ #endif
+ 
+diff -ru webkitgtk-2.18.2.orig/Source/bmalloc/bmalloc/Scavenger.cpp webkitgtk-2.18.2/Source/bmalloc/bmalloc/Scavenger.cpp
+--- webkitgtk-2.18.2.orig/Source/bmalloc/bmalloc/Scavenger.cpp	2017-11-06 02:16:18.000000000 +1300
++++ webkitgtk-2.18.2/Source/bmalloc/bmalloc/Scavenger.cpp	2017-11-06 03:03:08.000000000 +1300
+@@ -28,6 +28,9 @@
+ #include "AvailableMemory.h"
+ #include "Heap.h"
+ #include <thread>
++#if BOS(DARWIN)
++#include <pthread/qos.h>
++#endif
+ 
+ namespace bmalloc {
+ 
