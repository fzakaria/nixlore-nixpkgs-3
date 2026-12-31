From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.cemu: init at 0-unstable-2026-12-28
Date: Thu, 31 Dec 2026 21:16:05 +0000
Message-ID: <609960.patch.997332a9de44@nixpkgs.nixlore.dev>
In-Reply-To: <609960@nixpkgs.nixlore.dev>
References: <609960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609960/commits/997332a9de446945453571ecbb97ba5591069438
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 .../li/libretroPackages/cores/cemu.nix        | 114 ++++++++++++++++++
 pkgs/by-name/li/libretroPackages/packages.nix |   2 +
 2 files changed, 116 insertions(+)
 create mode 100644 pkgs/by-name/li/libretroPackages/cores/cemu.nix

diff --git a/pkgs/by-name/li/libretroPackages/cores/cemu.nix b/pkgs/by-name/li/libretroPackages/cores/cemu.nix
new file mode 100644
index 000000000000..8e52b5a9059c
--- /dev/null
+++ b/pkgs/by-name/li/libretroPackages/cores/cemu.nix
@@ -0,0 +1,114 @@
+{
+  lib,
+  boost,
+  cmake,
+  curl,
+  fetchFromGitHub,
+  fmt,
+  glm,
+  glslang,
+  libGL,
+  libpng,
+  libusb1,
+  libx11,
+  libxcb,
+  libxrender,
+  libzip,
+  mkLibretroCore,
+  moltenvk,
+  nasm,
+  openssl,
+  pkg-config,
+  pugixml,
+  rapidjson,
+  spirv-tools,
+  stdenv,
+  zstd,
+}:
+mkLibretroCore (finalAttrs: {
+  core = "cemu";
+  version = "0-unstable-2026-12-28";
+
+  src = fetchFromGitHub {
+    owner = "WizzardSK";
+    repo = "cemu-libretro";
+    rev = "36993c08bc45b10f6b09147a55e6259024c95085";
+    hash = "sha256-FY81H3lFCn5iFJDdvKMEkqT4PLwfUThEnoUNSuVi8ws=";
+    fetchSubmodules = true;
+  };
+
+  extraNativeBuildInputs = [
+    cmake
+    nasm
+    pkg-config
+  ];
+
+  extraBuildInputs = [
+    boost
+    curl
+    fmt
+    glm
+    glslang
+    libpng
+    libusb1
+    libzip
+    openssl
+    pugixml
+    rapidjson
+    spirv-tools
+    zstd
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    libGL
+    libx11
+    libxcb
+    libxrender
+  ];
+
+  makefile = "Makefile";
+
+  postPatch = ''
+    # The commit is shown in the log
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'EMULATOR_HASH=''${GIT_HASH}' "EMULATOR_HASH=${finalAttrs.src.rev}"
+
+    # Use the bundled game profiles and fonts
+    substituteInPlace src/libretro/CemuLibretro.cpp \
+      --replace-fail "sysPath,             // data path" '"${placeholder "out"}/share/cemu",'
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace src/Cafe/HW/Latte/Renderer/Vulkan/VulkanAPI.cpp \
+      --replace-fail "libMoltenVK.dylib" "${moltenvk}/lib/libMoltenVK.dylib"
+
+    # LTO needs LLVM's ar, which is not available under the name CMake looks for
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "set(CMAKE_INTERPROCEDURAL_OPTIMIZATION_RELEASE ON)" ""
+  '';
+
+  cmakeFlags = [
+    (lib.cmakeBool "ENABLE_VCPKG" false)
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    # Only used by the standalone emulator
+    (lib.cmakeBool "ENABLE_WAYLAND" false)
+  ];
+
+  postBuild = "cd ../bin";
+
+  postInstall = ''
+    mkdir -p $out/share/cemu
+    cp -r gameProfiles resources $out/share/cemu
+  '';
+
+  meta = {
+    description = "Port of Cemu to libretro";
+    homepage = "https://github.com/WizzardSK/cemu-libretro";
+    license = with lib.licenses; [
+      mpl20
+      # graphic packs
+      cc0
+      # fonts
+      ofl
+    ];
+  };
+})
diff --git a/pkgs/by-name/li/libretroPackages/packages.nix b/pkgs/by-name/li/libretroPackages/packages.nix
index b240c5f43b83..be167d5ba850 100644
--- a/pkgs/by-name/li/libretroPackages/packages.nix
+++ b/pkgs/by-name/li/libretroPackages/packages.nix
@@ -56,6 +56,8 @@ lib.makeScope newScope (self: {
 
   cap32 = self.callPackage ./cores/cap32.nix { };
 
+  cemu = self.callPackage ./cores/cemu.nix { };
+
   citra = self.callPackage ./cores/citra.nix { };
 
   desmume = self.callPackage ./cores/desmume.nix { };
