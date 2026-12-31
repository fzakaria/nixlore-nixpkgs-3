From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.rpcs3: init at 0-unstable-2026-12-29
Date: Thu, 31 Dec 2026 23:54:53 +0000
Message-ID: <609981.patch.e0db59b43ac7@nixpkgs.nixlore.dev>
In-Reply-To: <609981@nixpkgs.nixlore.dev>
References: <609981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609981/commits/e0db59b43ac7f465902e063637325745bd3e704d
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 .../li/libretroPackages/cores/rpcs3.nix       | 134 ++++++++++++++++++
 pkgs/by-name/li/libretroPackages/packages.nix |   2 +
 2 files changed, 136 insertions(+)
 create mode 100644 pkgs/by-name/li/libretroPackages/cores/rpcs3.nix

diff --git a/pkgs/by-name/li/libretroPackages/cores/rpcs3.nix b/pkgs/by-name/li/libretroPackages/cores/rpcs3.nix
new file mode 100644
index 000000000000..ebc30a129467
--- /dev/null
+++ b/pkgs/by-name/li/libretroPackages/cores/rpcs3.nix
@@ -0,0 +1,134 @@
+{
+  lib,
+  cmake,
+  curl,
+  darwinMinVersionHook,
+  fetchFromGitHub,
+  ffmpeg,
+  glew,
+  glslang,
+  libGL,
+  libpng,
+  libusb1,
+  libx11,
+  llvm,
+  miniupnpc,
+  mkLibretroCore,
+  moltenvk,
+  pkg-config,
+  protobuf_33,
+  pugixml,
+  rtmidi,
+  stdenv,
+  vulkan-headers,
+  vulkan-loader,
+  vulkan-memory-allocator,
+  zstd,
+}:
+mkLibretroCore (finalAttrs: {
+  core = "rpcs3";
+  version = "0-unstable-2026-12-29";
+
+  src = fetchFromGitHub {
+    owner = "WizzardSK";
+    repo = "rpcs3-libretro";
+    rev = "000469e3012540054b521398182ad34d1e0bbcf7";
+    postCheckout = ''
+      cd $out/3rdparty
+      git submodule update --init --depth 1 \
+        fusion/fusion asmjit/asmjit yaml-cpp/yaml-cpp SoundTouch/soundtouch stblib/stb \
+        wolfssl/wolfssl
+    '';
+    hash = "sha256-p9WgjllgE1H55/wbelqr3V8TdKKRIMFLiDnTQaNuIGs=";
+  };
+
+  extraNativeBuildInputs = [
+    cmake
+    pkg-config
+    protobuf_33
+  ];
+
+  extraBuildInputs = [
+    curl
+    ffmpeg
+    glslang
+    libpng
+    libusb1
+    # Same version as Mesa's, mixing two versions in RetroArch crashes
+    llvm
+    miniupnpc
+    protobuf_33
+    pugixml
+    rtmidi
+    vulkan-headers
+    vulkan-memory-allocator
+    zstd
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    glew
+    libGL
+    libx11
+    vulkan-loader
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # os_sync_wait_on_address
+    (darwinMinVersionHook "14.4")
+    moltenvk
+  ];
+
+  makefile = "Makefile";
+
+  # Crashes with the firmware installed, PPUAnalyser.cpp makes a std::span
+  # that ends before its start
+  hardeningDisable = [ "libcxxhardeningfast" ];
+
+  postPatch = ''
+    # Only the shared library is available
+    substituteInPlace 3rdparty/CMakeLists.txt \
+      --replace-fail "set(GLEW_USE_STATIC_LIBS ON)" ""
+
+    # The commit is shown in the log
+    substituteInPlace rpcs3/libretro/upstream_version.cmake \
+      --replace-fail 'set(RPCS3_LIBRETRO_VERSION "''${_RPCS3_VERSION}")' \
+        'set(RPCS3_LIBRETRO_VERSION "''${_RPCS3_VERSION} (libretro core ${lib.sources.shortRev finalAttrs.src.rev})")'
+
+    # Upstream downloads the current game patches. The core works without them,
+    # users can add their own patch.yml
+    substituteInPlace rpcs3/libretro/embed_patches.cmake \
+      --replace-fail "file(DOWNLOAD" "message(STATUS"
+  '';
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_SHARED_LIBS" false)
+    (lib.cmakeBool "USE_NATIVE_INSTRUCTIONS" false)
+    (lib.cmakeBool "USE_SYSTEM_FFMPEG" true)
+    (lib.cmakeBool "USE_SYSTEM_GLSLANG" true)
+    (lib.cmakeBool "USE_SYSTEM_LIBPNG" true)
+    (lib.cmakeBool "USE_SYSTEM_LIBUSB" true)
+    (lib.cmakeBool "USE_SYSTEM_MINIUPNPC" true)
+    (lib.cmakeBool "USE_SYSTEM_PROTOBUF" true)
+    (lib.cmakeBool "USE_SYSTEM_PUGIXML" true)
+    (lib.cmakeBool "USE_SYSTEM_RTMIDI" true)
+    (lib.cmakeBool "USE_SYSTEM_VULKAN_MEMORY_ALLOCATOR" true)
+    (lib.cmakeBool "USE_SYSTEM_ZSTD" true)
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # Off in upstream's macOS builds
+    (lib.cmakeBool "USE_LTO" false)
+    (lib.cmakeBool "USE_SYSTEM_MVK" true)
+    (lib.cmakeFeature "Vulkan_LIBRARY" "${moltenvk}/lib/libMoltenVK.dylib")
+  ];
+
+  postBuild = "cd rpcs3/libretro";
+
+  meta = {
+    description = "Port of RPCS3 to libretro";
+    homepage = "https://github.com/WizzardSK/rpcs3-libretro";
+    license = with lib.licenses; [
+      gpl2Only
+      # Vendors wolfSSL, see the comment in the rpcs3 package
+      gpl3Plus
+      unfree
+    ];
+  };
+})
diff --git a/pkgs/by-name/li/libretroPackages/packages.nix b/pkgs/by-name/li/libretroPackages/packages.nix
index b240c5f43b83..1dacc6a7f7ef 100644
--- a/pkgs/by-name/li/libretroPackages/packages.nix
+++ b/pkgs/by-name/li/libretroPackages/packages.nix
@@ -213,6 +213,8 @@ lib.makeScope newScope (self: {
 
   retro8 = self.callPackage ./cores/retro8.nix { };
 
+  rpcs3 = self.callPackage ./cores/rpcs3.nix { };
+
   same_cdi = self.callPackage ./cores/same_cdi.nix { }; # the name is not a typo
 
   sameduck = self.callPackage ./cores/sameduck.nix { };
