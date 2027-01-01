From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.openmsx: init at 0-unstable-2026-12-23
Date: Fri, 01 Jan 2027 10:50:45 +0000
Message-ID: <610104.patch.fb4d5fbbbb03@nixpkgs.nixlore.dev>
In-Reply-To: <610104@nixpkgs.nixlore.dev>
References: <610104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610104/commits/fb4d5fbbbb039624a8e3d559bbbf96e97a656f9b
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 .../li/libretroPackages/cores/openmsx.nix     | 100 ++++++++++++++++++
 pkgs/by-name/li/libretroPackages/packages.nix |   2 +
 2 files changed, 102 insertions(+)
 create mode 100644 pkgs/by-name/li/libretroPackages/cores/openmsx.nix

diff --git a/pkgs/by-name/li/libretroPackages/cores/openmsx.nix b/pkgs/by-name/li/libretroPackages/cores/openmsx.nix
new file mode 100644
index 000000000000..27b14ca28cf5
--- /dev/null
+++ b/pkgs/by-name/li/libretroPackages/cores/openmsx.nix
@@ -0,0 +1,100 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  freetype,
+  glew,
+  libGL,
+  libpng,
+  mkLibretroCore,
+  pkg-config,
+  python3,
+  sdl3,
+  sdl3-ttf,
+  tcl,
+}:
+let
+  # RetroArch links to SDL2, which has the same symbol names. The core only
+  # needs events and surfaces
+  sdl3Static = sdl3.overrideAttrs (old: {
+    cmakeFlags = old.cmakeFlags ++ [
+      (lib.cmakeBool "BUILD_SHARED_LIBS" false)
+      (lib.cmakeBool "SDL_DEPS_SHARED" true)
+      (lib.cmakeBool "SDL_AUDIO" false)
+      (lib.cmakeBool "SDL_HAPTIC" false)
+      (lib.cmakeBool "SDL_JOYSTICK" false)
+      (lib.cmakeBool "SDL_UNIX_CONSOLE_BUILD" true)
+      (lib.cmakeBool "SDL_VIDEO" false)
+    ];
+    doCheck = false;
+  });
+  sdl3TtfStatic = (sdl3-ttf.override { sdl3 = sdl3Static; }).overrideAttrs (old: {
+    cmakeFlags = old.cmakeFlags ++ [
+      (lib.cmakeBool "BUILD_SHARED_LIBS" false)
+      (lib.cmakeBool "SDLTTF_HARFBUZZ" false)
+      (lib.cmakeBool "SDLTTF_PLUTOSVG" false)
+    ];
+  });
+in
+mkLibretroCore (finalAttrs: {
+  core = "openmsx";
+  version = "0-unstable-2026-12-23";
+
+  src = fetchFromGitHub {
+    owner = "WizzardSK";
+    repo = "openmsx-libretro";
+    rev = "02184f72dfb1e4ee13a403f95eedd2ee79eb76d0";
+    hash = "sha256-xNxKkw7S8jLk8fHwejNbQ7rVhkJzILmJGgCTo780sk4=";
+  };
+
+  # Shut down Tcl before the core is unloaded, otherwise RetroArch hangs on exit
+  postPatch = ''
+    substituteInPlace src/libretro/LibretroCore.cc \
+      --replace-fail "void retro_deinit() {}" "void retro_deinit() { Tcl_Finalize(); }"
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace build/probe.py \
+      --replace-fail "distroRoot = '/usr/local'" "distroRoot = None"
+  '';
+
+  extraNativeBuildInputs = [
+    libpng # libpng-config
+    pkg-config
+    python3
+  ];
+
+  extraBuildInputs = [
+    freetype
+    glew
+    libpng
+    sdl3Static
+    sdl3TtfStatic
+    tcl
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ libGL ];
+
+  env = {
+    LIBRETRO = "true";
+    LIBRETRO_COMMIT = builtins.substring 0 7 finalAttrs.src.rev;
+    NIX_LDFLAGS = "-lfreetype"; # for the static SDL3_ttf
+    OPENMSX_TARGET_CPU = stdenv.hostPlatform.parsed.cpu.name;
+    OPENMSX_TARGET_OS = stdenv.hostPlatform.parsed.kernel.name;
+    TCL_CONFIG = "${tcl}/lib";
+  };
+
+  makefile = "GNUmakefile";
+
+  postBuild = "cd derived/*/lib";
+
+  meta = {
+    description = "Port of openMSX to libretro";
+    homepage = "https://github.com/WizzardSK/openmsx-libretro";
+    license = with lib.licenses; [
+      boost # utf8 headers
+      bsd2 # C-BIOS
+      bsd3 # ymfm
+      gpl2Plus
+      mit # Dear ImGui
+    ];
+  };
+})
diff --git a/pkgs/by-name/li/libretroPackages/packages.nix b/pkgs/by-name/li/libretroPackages/packages.nix
index be167d5ba850..4732f26fa055 100644
--- a/pkgs/by-name/li/libretroPackages/packages.nix
+++ b/pkgs/by-name/li/libretroPackages/packages.nix
@@ -176,6 +176,8 @@ lib.makeScope newScope (self: {
 
   openlara = self.callPackage ./cores/openlara.nix { };
 
+  openmsx = self.callPackage ./cores/openmsx.nix { };
+
   opera = self.callPackage ./cores/opera.nix { };
 
   panda3ds = self.callPackage ./cores/panda3ds.nix { };
