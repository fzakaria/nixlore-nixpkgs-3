From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.azahar: init at 2127.1.1
Date: Tue, 29 Dec 2026 11:36:35 +0000
Message-ID: <608889.patch.aad0ddb87577@nixpkgs.nixlore.dev>
In-Reply-To: <608889@nixpkgs.nixlore.dev>
References: <608889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608889/commits/aad0ddb87577f3248980f4888909467bb476c549
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 .../li/libretroPackages/cores/azahar.nix      | 100 ++++++++++++++++++
 pkgs/by-name/li/libretroPackages/packages.nix |   2 +
 2 files changed, 102 insertions(+)
 create mode 100644 pkgs/by-name/li/libretroPackages/cores/azahar.nix

diff --git a/pkgs/by-name/li/libretroPackages/cores/azahar.nix b/pkgs/by-name/li/libretroPackages/cores/azahar.nix
new file mode 100644
index 000000000000..f60f176d4213
--- /dev/null
+++ b/pkgs/by-name/li/libretroPackages/cores/azahar.nix
@@ -0,0 +1,100 @@
+{
+  lib,
+  stdenv,
+  boost192,
+  cmake,
+  cryptopp,
+  dynarmic,
+  enet,
+  fetchFromGitHub,
+  fmt,
+  glslang,
+  inih,
+  mkLibretroCore,
+  nix-update-script,
+  nlohmann_json,
+  oaknut,
+  openssl,
+  pkg-config,
+  python3,
+  robin-map,
+  soundtouch,
+  vulkan-headers,
+  vulkan-loader,
+  vulkan-memory-allocator,
+  xbyak,
+}:
+
+let
+  # Games crash on darwin without the ICL/libc++ 22 fix.
+  # Drop when the default Boost is 1.92+
+  # https://github.com/boostorg/icl/pull/54
+  boost = boost192;
+in
+mkLibretroCore (finalAttrs: {
+  core = "azahar";
+  version = "2127.1.1";
+
+  src = fetchFromGitHub {
+    owner = "azahar-emu";
+    repo = "azahar";
+    tag = finalAttrs.version;
+    postCheckout = ''
+      git -C "$out/externals" submodule update --init \
+        teakra zstd spirv-headers spirv-tools sirit xxHash faad2/faad2 \
+        lodepng/lodepng dds-ktx nihstro microtar libretro-common/libretro-common \
+        "$out/dist/compatibility_list"
+      echo "${finalAttrs.version}" > "$out/GIT-TAG"
+      git -C "$out" rev-parse HEAD > "$out/GIT-COMMIT"
+    '';
+    hash = "sha256-W71ZPsmIZOPx0LJRf/bdBiOTu51Xt7vxTdnHL9T6AVQ=";
+  };
+
+  extraNativeBuildInputs = [
+    cmake
+    pkg-config
+    python3
+  ];
+
+  extraBuildInputs = [
+    boost
+    cryptopp
+    (dynarmic.override { inherit boost; })
+    enet
+    fmt
+    glslang
+    inih
+    nlohmann_json
+    openssl
+    robin-map
+    soundtouch
+    vulkan-headers
+    vulkan-loader
+    vulkan-memory-allocator
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isx86_64 [ xbyak ]
+  ++ lib.optionals stdenv.hostPlatform.isAarch64 [ oaknut ];
+
+  makefile = "Makefile";
+
+  cmakeFlags = [
+    (lib.cmakeBool "ENABLE_LIBRETRO" true)
+    (lib.cmakeBool "ENABLE_TESTS" false)
+    (lib.cmakeBool "USE_SYSTEM_LIBS" true)
+    (lib.cmakeBool "DISABLE_SYSTEM_CPP_HTTPLIB" true)
+    (lib.cmakeBool "DISABLE_SYSTEM_LODEPNG" true)
+    (lib.cmakeBool "DISABLE_SYSTEM_SPIRV_HEADERS" true)
+    # Needs zstd_seekable, which nixpkgs doesn't package
+    (lib.cmakeBool "DISABLE_SYSTEM_ZSTD" true)
+  ];
+
+  postBuild = "cd bin/Release";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Azahar libretro core, a Nintendo 3DS emulator based on Citra";
+    homepage = "https://github.com/azahar-emu/azahar";
+    license = lib.licenses.gpl3Plus;
+  };
+})
diff --git a/pkgs/by-name/li/libretroPackages/packages.nix b/pkgs/by-name/li/libretroPackages/packages.nix
index d030862e2ed5..8e01e5fd8aca 100644
--- a/pkgs/by-name/li/libretroPackages/packages.nix
+++ b/pkgs/by-name/li/libretroPackages/packages.nix
@@ -8,6 +8,8 @@ lib.makeScope newScope (self: {
 
   atari800 = self.callPackage ./cores/atari800.nix { };
 
+  azahar = self.callPackage ./cores/azahar.nix { };
+
   beetle-gba = self.callPackage ./cores/beetle-gba.nix { };
 
   beetle-lynx = self.callPackage ./cores/beetle-lynx.nix { };
