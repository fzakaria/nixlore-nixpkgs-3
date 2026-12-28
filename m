From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libretro.pcsx2: switch to libretro/parallel-ps2, drop outdated workarounds
Date: Mon, 28 Dec 2026 10:53:56 +0000
Message-ID: <608413.patch.a06d565788b2@nixpkgs.nixlore.dev>
In-Reply-To: <608413@nixpkgs.nixlore.dev>
References: <608413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608413/commits/a06d565788b26f0150ce9e4f7a1df9b4a62ee6db
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 .../li/libretroPackages/cores/pcsx2.nix       | 47 ++++---------------
 1 file changed, 10 insertions(+), 37 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/pcsx2.nix b/pkgs/by-name/li/libretroPackages/cores/pcsx2.nix
index d6a5937a8053..b75259a9a6d8 100644
--- a/pkgs/by-name/li/libretroPackages/cores/pcsx2.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/pcsx2.nix
@@ -2,61 +2,34 @@
   lib,
   cmake,
   fetchFromGitHub,
-  libGL,
-  libGLU,
   mkLibretroCore,
-  perl,
-  pkg-config,
-  xz,
 }:
-mkLibretroCore {
+mkLibretroCore (finalAttrs: {
   core = "pcsx2";
   version = "0-unstable-2026-12-26";
 
   src = fetchFromGitHub {
     owner = "libretro";
-    repo = "ps2";
+    repo = "parallel-ps2";
     rev = "a28c11eaa79e4a25cc7d593d1af1c4c96d698007";
     hash = "sha256-LDEWove5SkgwUIjnqiwVOXI0vaAlvygorKEn9O3iQVE=";
-    fetchSubmodules = true;
   };
 
-  extraNativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
+  postPatch = ''
+    substituteInPlace cmake/BuildParameters.cmake \
+      --replace-fail '"''${GIT_VERSION}"' '"${builtins.substring 0 7 finalAttrs.src.rev}"'
+  '';
 
-  extraBuildInputs = [
-    libGL
-    libGLU
-    perl
-    xz
-  ];
-
-  cmakeFlags = with lib.strings; [
-    # Workaround the following error:
-    # > CMake Error at 3rdparty/libzip/libzip/CMakeLists.txt:1 (cmake_minimum_required):
-    # > Compatibility with CMake < 3.5 has been removed from CMake.
-    #
-    # > Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
-    # > to tell CMake that the project requires at least <min> but has been updated
-    # > to work with policies introduced by <max> or earlier.
-    #
-    # > Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.
-    (cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5")
-    # Explicitly set ARCH_FLAG to avoid -march=native
-    # https://github.com/libretro/ps2/blob/9485a53fa5aa2bff17e04518116107f81a8c82e3/cmake/BuildParameters.cmake#L106-L117
-    (cmakeFeature "ARCH_FLAG" "-msse4.1")
-  ];
+  extraNativeBuildInputs = [ cmake ];
 
   makefile = "Makefile";
 
   preInstall = "cd bin";
 
   meta = {
-    description = "Port of PCSX2 to libretro";
-    homepage = "https://github.com/libretro/ps2";
+    description = "Port of PCSX2 to libretro (ParaLLEl PS2)";
+    homepage = "https://github.com/libretro/parallel-ps2";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.x86;
   };
-}
+})
