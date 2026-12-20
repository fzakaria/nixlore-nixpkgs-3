From: "Philippe Laflamme" <philippe.laflamme@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.armsx2: init at 3.0.4
Date: Sun, 20 Dec 2026 07:33:44 +0000
Message-ID: <604965.patch.69dfffb9e8c1@nixpkgs.nixlore.dev>
In-Reply-To: <604965@nixpkgs.nixlore.dev>
References: <604965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604965/commits/69dfffb9e8c16291a55d52a829e3c259689c0322
X-GitHub-Login: plaflamme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (gemini-helium)
---
 .../li/libretroPackages/cores/armsx2.nix      | 108 ++++++++++++++++++
 pkgs/by-name/li/libretroPackages/packages.nix |   2 +
 2 files changed, 110 insertions(+)
 create mode 100644 pkgs/by-name/li/libretroPackages/cores/armsx2.nix

diff --git a/pkgs/by-name/li/libretroPackages/cores/armsx2.nix b/pkgs/by-name/li/libretroPackages/cores/armsx2.nix
new file mode 100644
index 000000000000..f538ab6bfe79
--- /dev/null
+++ b/pkgs/by-name/li/libretroPackages/cores/armsx2.nix
@@ -0,0 +1,108 @@
+{
+  lib,
+  cmake,
+  fetchFromGitHub,
+  mkLibretroCore,
+  pkg-config,
+  ninja,
+  nix-update-script,
+  llvmPackages,
+  curl,
+  dbus,
+  fontconfig,
+  freetype,
+  libjpeg,
+  libpcap,
+  libpng,
+  libwebp,
+  lz4,
+  plutosvg,
+  plutovg,
+  sdl3,
+  shaderc,
+  udev,
+  vulkan-headers,
+  zlib,
+  zstd,
+}:
+# ARMSX2's ARM64 code requires Clang for __attribute__((preserve_most))
+(mkLibretroCore.override { stdenv = llvmPackages.stdenv; }) (finalAttrs: {
+  core = "armsx2";
+  version = "3.0.4";
+
+  src = fetchFromGitHub {
+    owner = "ARMSX2";
+    repo = "ARMSX2";
+    tag = finalAttrs.version;
+    hash = "sha256-4674UJfkF9GqcJMKwwysZv/tMDUpYNAnXTbxeEgO12A=";
+  };
+
+  extraNativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+  ];
+
+  # all of these are required even when building for libretro
+  # see cmake/SearchForStuff.cmake
+  extraBuildInputs = [
+    curl
+    dbus
+    fontconfig
+    freetype
+    libjpeg
+    libpcap
+    libpng
+    libwebp
+    lz4
+    plutosvg
+    plutovg
+    sdl3
+    shaderc
+    udev
+    vulkan-headers
+    zlib
+    zstd
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "ENABLE_LIBRETRO" true)
+    (lib.cmakeBool "ENABLE_QT_UI" false)
+    (lib.cmakeBool "ENABLE_SDL_FRONTEND" false)
+    (lib.cmakeBool "ENABLE_GSRUNNER" false)
+    (lib.cmakeBool "ENABLE_TESTS" false)
+    (lib.cmakeBool "ENABLE_RECOMPILER_TEST_HOOKS" false)
+    (lib.cmakeBool "ENABLE_SETCAP" false)
+    (lib.cmakeBool "USE_BACKTRACE" false)
+    (lib.cmakeBool "X11_API" false)
+    (lib.cmakeBool "WAYLAND_API" false)
+    (lib.cmakeBool "DISABLE_ADVANCE_SIMD" true)
+    (lib.cmakeBool "CMAKE_DISABLE_PRECOMPILE_HEADERS" true)
+    (lib.cmakeBool "PACKAGE_MODE" true)
+    (lib.cmakeFeature "ARMSX2_VERSION" finalAttrs.version)
+    # Tries to download patches.zip during the build
+    (lib.cmakeBool "ARMSX2_EMBED_PATCHES" false)
+  ];
+
+  postBuild = "cd bin";
+
+  # shaderc is loaded with dlopen
+  postFixup = ''
+    patchelf --add-rpath ${lib.getLib shaderc}/lib $out/lib/retroarch/cores/armsx2_libretro.so
+  '';
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--use-github-releases"
+      "--version-regex"
+      "^([0-9.]+)$"
+    ];
+  };
+
+  meta = {
+    description = "ARMSX2 PlayStation 2 emulator libretro core";
+    homepage = "https://github.com/ARMSX2/ARMSX2";
+    license = lib.licenses.gpl3Plus;
+    platforms = [ "aarch64-linux" ];
+  };
+})
diff --git a/pkgs/by-name/li/libretroPackages/packages.nix b/pkgs/by-name/li/libretroPackages/packages.nix
index 65ef8f3e8a57..84af57ee5a6f 100644
--- a/pkgs/by-name/li/libretroPackages/packages.nix
+++ b/pkgs/by-name/li/libretroPackages/packages.nix
@@ -6,6 +6,8 @@
 lib.makeScope newScope (self: {
   mkLibretroCore = self.callPackage ./mkLibretroCore.nix { };
 
+  armsx2 = self.callPackage ./cores/armsx2.nix { };
+
   atari800 = self.callPackage ./cores/atari800.nix { };
 
   beetle-gba = self.callPackage ./cores/beetle-gba.nix { };
