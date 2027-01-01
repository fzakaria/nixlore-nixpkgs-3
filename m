From: "Philippe Laflamme" <philippe.laflamme@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] libretro.armsx2: init at 3.0.4
Date: Fri, 01 Jan 2027 23:23:40 +0000
Message-ID: <610352.patch.de1bc00e02a1@nixpkgs.nixlore.dev>
In-Reply-To: <610352@nixpkgs.nixlore.dev>
References: <610352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610352/commits/de1bc00e02a15a56a32da5414da96b7eff8beeac
X-GitHub-Login: init0-lux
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
index 02857b55b951..9df5f6550780 100644
--- a/pkgs/by-name/li/libretroPackages/packages.nix
+++ b/pkgs/by-name/li/libretroPackages/packages.nix
@@ -10,6 +10,8 @@ lib.makeScope newScope (self: {
 
   applewin = self.callPackage ./cores/applewin.nix { };
 
+  armsx2 = self.callPackage ./cores/armsx2.nix { };
+
   atari800 = self.callPackage ./cores/atari800.nix { };
 
   azahar = self.callPackage ./cores/azahar.nix { };
