From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/74] libretro.vita3k: init at 0-unstable-2026-12-27
Date: Thu, 31 Dec 2026 04:00:20 +0000
Message-ID: <609704.patch.6d333195180b@nixpkgs.nixlore.dev>
In-Reply-To: <609704@nixpkgs.nixlore.dev>
References: <609704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609704/commits/6d333195180ba20c6fa19ce54a998a19a8f992df
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 .../li/libretroPackages/cores/vita3k.nix      | 96 +++++++++++++++++++
 pkgs/by-name/li/libretroPackages/packages.nix |  2 +
 2 files changed, 98 insertions(+)
 create mode 100644 pkgs/by-name/li/libretroPackages/cores/vita3k.nix

diff --git a/pkgs/by-name/li/libretroPackages/cores/vita3k.nix b/pkgs/by-name/li/libretroPackages/cores/vita3k.nix
new file mode 100644
index 000000000000..93d85d1635ce
--- /dev/null
+++ b/pkgs/by-name/li/libretroPackages/cores/vita3k.nix
@@ -0,0 +1,96 @@
+{
+  lib,
+  boost,
+  clangStdenv,
+  cmake,
+  curl,
+  darwin,
+  dbus,
+  fetchFromGitHub,
+  ffmpeg_7,
+  mkLibretroCore,
+  moltenvk,
+  openssl,
+  pkg-config,
+  python3,
+  sdl3,
+}:
+mkLibretroCore.override { stdenv = clangStdenv; } (finalAttrs: {
+  core = "vita3k";
+  version = "0-unstable-2026-12-27";
+
+  src = fetchFromGitHub {
+    owner = "WizzardSK";
+    repo = "vita3k-libretro";
+    rev = "5caefdf36a8315d66b107386aa6f7f5e5ce79988";
+    hash = "sha256-s73METxq4HPGS6ZXlyoVAQ4DhFTOizhxGFznHf6QiTw=";
+    fetchSubmodules = true;
+  };
+
+  extraNativeBuildInputs = [
+    cmake
+    pkg-config
+    python3
+  ]
+  ++ lib.optionals clangStdenv.hostPlatform.isDarwin [
+    # mig, for dynarmic's macOS exception handler
+    darwin.bootstrap_cmds
+  ];
+
+  extraBuildInputs = [
+    boost
+    curl
+    ffmpeg_7
+    openssl
+    sdl3
+  ]
+  ++ lib.optionals clangStdenv.hostPlatform.isLinux [ dbus ]
+  ++ lib.optionals clangStdenv.hostPlatform.isDarwin [ moltenvk ];
+
+  makefile = "Makefile";
+
+  postPatch = ''
+    # The system libraries use the shared C++ runtime
+    substituteInPlace vita3k/libretro/CMakeLists.txt \
+      --replace-fail "target_link_libraries(vita3k_libretro PRIVATE -static-libgcc -static-libstdc++)" "" \
+      --replace-fail 'VITA3K_LIBRETRO_COMMIT "unknown"' 'VITA3K_LIBRETRO_COMMIT "${finalAttrs.src.rev}"'
+
+    substituteInPlace external/CMakeLists.txt \
+      --replace-fail "add_subdirectory(sdl)" "find_package(SDL3 REQUIRED CONFIG GLOBAL)"
+
+    # Upstream downloads MoltenVK on macOS. The core only needs its headers, at
+    # runtime it uses the one from RetroArch
+    substituteInPlace external/CMakeLists.txt \
+      --replace-fail 'if(NOT EXISTS "''${CMAKE_BINARY_DIR}/external/MoltenVK-macos.tar")' "if(FALSE)" \
+      --replace-fail 'if(NOT EXISTS "''${CMAKE_BINARY_DIR}/external/MoltenVK")' "if(FALSE)"
+
+    # Upstream downloads a prebuilt FFmpeg. The AAC decoder uses internal headers
+    # of libavcodec that come with it, so the versions must match
+    for header in version.h version_major.h; do
+      cmp external/ffmpeg/include/libavcodec/$header ${lib.getDev ffmpeg_7}/include/libavcodec/$header
+    done
+    cat > external/ffmpeg/CMakeLists.txt <<'EOF'
+    find_package(PkgConfig REQUIRED)
+    pkg_check_modules(FFMPEG REQUIRED IMPORTED_TARGET
+      libavformat libavcodec libswscale libavutil libavfilter libswresample)
+    add_library(ffmpeg INTERFACE)
+    target_include_directories(ffmpeg INTERFACE "''${CMAKE_CURRENT_SOURCE_DIR}/include")
+    target_link_libraries(ffmpeg INTERFACE PkgConfig::FFMPEG)
+    EOF
+  '';
+
+  cmakeFlags = [ (lib.cmakeBool "VITA3K_FORCE_SYSTEM_BOOST" true) ];
+
+  postBuild = "cd lib";
+
+  meta = {
+    description = "Port of Vita3K to libretro";
+    homepage = "https://github.com/WizzardSK/vita3k-libretro";
+    license = lib.licenses.gpl2Plus;
+    platforms = [
+      "aarch64-darwin"
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
+  };
+})
diff --git a/pkgs/by-name/li/libretroPackages/packages.nix b/pkgs/by-name/li/libretroPackages/packages.nix
index da20b859b0b7..549f20dde485 100644
--- a/pkgs/by-name/li/libretroPackages/packages.nix
+++ b/pkgs/by-name/li/libretroPackages/packages.nix
@@ -279,6 +279,8 @@ lib.makeScope newScope (self: {
 
   virtualjaguar = self.callPackage ./cores/virtualjaguar.nix { };
 
+  vita3k = self.callPackage ./cores/vita3k.nix { };
+
   x1 = self.callPackage ./cores/x1.nix { };
 
   yabause = self.callPackage ./cores/yabause.nix { };
