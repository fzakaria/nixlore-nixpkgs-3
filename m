From: "kinnrai" <me@kinnrai.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] blender: refresh Darwin linker patch for 5.3
Date: Sun, 20 Dec 2026 20:34:36 +0000
Message-ID: <605195.patch.f4ce7e6f9a74@nixpkgs.nixlore.dev>
In-Reply-To: <605195@nixpkgs.nixlore.dev>
References: <605195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605195/commits/f4ce7e6f9a7498a284a7e12cae95c2b8c3d4de57
X-GitHub-Login: kinnrai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blender/darwin.patch | 20 +++++++-------------
 1 file changed, 7 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/bl/blender/darwin.patch b/pkgs/by-name/bl/blender/darwin.patch
index dfc1b40fdb9c..27cc4d23a1e7 100644
--- a/pkgs/by-name/bl/blender/darwin.patch
+++ b/pkgs/by-name/bl/blender/darwin.patch
@@ -51,21 +51,15 @@ diff --git a/build_files/cmake/platform/platform_apple.cmake b/build_files/cmake
  endif()
  
  if(WITH_PUGIXML)
-@@ -411,12 +403,12 @@
-   " -Wl,-unexported_symbols_list,'${PLATFORM_SYMBOLS_MAP}'"
- )
- 
--if(${XCODE_VERSION} VERSION_EQUAL 15.0)
-+if(FALSE)
-   # V4.5 specific workaround: Enforce the legacy Xcode linker to avoid incorrect
-   # assembly generation caused by known bugs in the modern linker shipped with
-   # Xcode 15.0. See issue #148792 for details.
+@@ -431,7 +423,7 @@
+   #
+   # NOTE: Using ld_classic costs minutes of extra linking time.
    string(APPEND PLATFORM_LINKFLAGS " -Wl,-ld_classic")
--elseif(${XCODE_VERSION} VERSION_GREATER_EQUAL 15.0)
+-else()
 +elseif(FALSE)
-   if("${CMAKE_OSX_ARCHITECTURES}" STREQUAL "x86_64" AND WITH_LEGACY_MACOS_X64_LINKER)
-     # Silence "no platform load command found in <static library>, assuming: macOS".
-     #
+   # Silence "ld: warning: ignoring duplicate libraries".
+   #
+   # The warning is introduced with Xcode 15 and is triggered when the same library
 diff --git a/source/blender/blendthumb/CMakeLists.txt b/source/blender/blendthumb/CMakeLists.txt
 --- a/source/blender/blendthumb/CMakeLists.txt
 +++ b/source/blender/blendthumb/CMakeLists.txt
