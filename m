From: "JohnMolotov" <johnmolotov@cryptolab.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] xrt-plugin-amdxdna: init at 2.21.75
Date: Mon, 27 Apr 2026 01:42:13 +0000
Message-ID: <513841.patch.de5b1564c121@nixpkgs.nixlore.dev>
In-Reply-To: <513841@nixpkgs.nixlore.dev>
References: <513841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513841/commits/de5b1564c1219ca2b9c08f6fdab90aaeb1fd16e8
X-GitHub-Login: JohnMolotov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../by-name/xr/xrt-plugin-amdxdna/package.nix | 123 ++++++++++++++++++
 pkgs/by-name/xr/xrt/package.nix               |  10 ++
 pkgs/by-name/xr/xrt/xdna.nix                  |  21 +++
 3 files changed, 154 insertions(+)
 create mode 100644 pkgs/by-name/xr/xrt-plugin-amdxdna/package.nix
 create mode 100644 pkgs/by-name/xr/xrt/xdna.nix

diff --git a/pkgs/by-name/xr/xrt-plugin-amdxdna/package.nix b/pkgs/by-name/xr/xrt-plugin-amdxdna/package.nix
new file mode 100644
index 000000000000..0d511082b806
--- /dev/null
+++ b/pkgs/by-name/xr/xrt-plugin-amdxdna/package.nix
@@ -0,0 +1,123 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch2,
+
+  # nativeBuildInputs
+  cmake,
+  gawk,
+  gitMinimal,
+  pkg-config,
+  python3,
+
+  xrt,
+  boost,
+  libdrm,
+  libuuid,
+  libelf,
+  ocl-icd,
+  opencl-headers,
+  ncurses,
+  libxml2,
+  yaml-cpp,
+  openssl,
+  rapidjson,
+  protobuf,
+  systemd,
+  libsystemtap,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xrt-plugin-amdxdna";
+  # nixpkgs-update: no auto update
+  # updated via the parent 'xrt' derivation
+  inherit (xrt) version;
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "amd";
+    repo = "xdna-driver";
+    tag = finalAttrs.version;
+    fetchSubmodules = true;
+    hash = "sha256-bBiI42bwap6O59MQdIylX7uz+fLUF75RTyNWTJfAFds=";
+  };
+
+  patches = [
+    # `std::memory_order` is a scoped enum since C++20 (needed for abseil)
+    (fetchpatch2 {
+      name = "fix-compilation-errors-with-gcc-16.patch";
+      url = "https://github.com/amd/xdna-driver/commit/72ac6dab9f283d9000ae140fc41908fa3393bc21.patch?full_index=1";
+      hash = "sha256-mXxKNY2miHMDcF4ouCIDFB9claBHhrxcio+8huPFgys=";
+    })
+    # Allow passing the distribution (LINUX_FLAVOR) to the bundled XRT instead of reading
+    # /etc/os-release
+    (fetchpatch2 {
+      name = "xrt-allow-overriding-linux-flavor.patch";
+      url = "https://github.com/Xilinx/XRT/commit/77d7a16ae16c5067a81b9a635e159d81052155f6.patch?full_index=1";
+      stripLen = 1;
+      extraPrefix = "xrt/";
+      hash = "sha256-mA2G0xHUG9LO+RZ8q2hCfFv53eJVRRwwYOdkavD7AvU=";
+    })
+  ];
+
+  # XDNA_BIN_DIR holds a second copy of the built libraries "for quick testing" at an absolute
+  # path, which CMake installs below the prefix. Point it at the prefix itself instead.
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail \
+        'set(XDNA_BIN_DIR      /bins)' \
+        'set(XDNA_BIN_DIR      .)'
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    gawk
+    gitMinimal
+    pkg-config
+    python3
+  ];
+
+  buildInputs = [
+    boost
+    libdrm
+    libelf
+    libsystemtap
+    libuuid
+    libxml2
+    ncurses
+    ocl-icd
+    opencl-headers
+    openssl
+    protobuf
+    rapidjson
+    systemd
+    yaml-cpp
+  ];
+
+  cmakeFlags = [
+    # The bundled XRT derives its own install directories by appending CMAKE_INSTALL_*DIR to the
+    # prefix, so the absolute values set by the cmake setup hook would install into `$out/$out`.
+    (lib.cmakeFeature "CMAKE_INSTALL_BINDIR" "bin")
+    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
+    (lib.cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" "include")
+    (lib.cmakeFeature "LINUX_FLAVOR" "nixos")
+    (lib.cmakeBool "SKIP_KMOD" true)
+    # Keep the soname of the bundled XRT libraries in sync with the xrt package
+    (lib.cmakeFeature "XRT_BUILD_NUMBER" (lib.versions.patch finalAttrs.version))
+  ];
+
+  meta = {
+    description = "AMD XDNA driver userspace plugin for XRT";
+    homepage = "https://github.com/amd/xdna-driver";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      anthonyroussel
+      GaetanLepage
+      JohnMolotov
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/xr/xrt/package.nix b/pkgs/by-name/xr/xrt/package.nix
index 89171866e5ed..06aa8ceaf90b 100644
--- a/pkgs/by-name/xr/xrt/package.nix
+++ b/pkgs/by-name/xr/xrt/package.nix
@@ -28,10 +28,15 @@
   # nativeInstallCheckInputs
   pkgConfigCheckHook,
   versionCheckHook,
+
+  # passthru
+  callPackage,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xrt";
+  # nixpkgs-update: no auto update
+  # updated together with xrt-plugin-amdxdna, which reuses this version as its source tag
   version = "2.21.75";
 
   __structuredAttrs = true;
@@ -167,6 +172,11 @@ stdenv.mkDerivation (finalAttrs: {
   versionCheckProgram = "${placeholder "out"}/bin/unwrapped/xrt-smi";
   pkgConfigModules = [ "xrt" ];
 
+  passthru = {
+    # XRT with AMD XDNA NPU support (Ryzen AI)
+    xdna = callPackage ./xdna.nix { xrt = finalAttrs.finalPackage; };
+  };
+
   meta = {
     description = "Xilinx Runtime for FPGA/ACAP devices";
     homepage = "https://github.com/Xilinx/XRT";
diff --git a/pkgs/by-name/xr/xrt/xdna.nix b/pkgs/by-name/xr/xrt/xdna.nix
new file mode 100644
index 000000000000..ad36912689ae
--- /dev/null
+++ b/pkgs/by-name/xr/xrt/xdna.nix
@@ -0,0 +1,21 @@
+{
+  symlinkJoin,
+  xrt,
+  xrt-plugin-amdxdna,
+}:
+
+# Merge xrt (headers) with xrt-plugin-amdxdna (NPU-aware libs).
+# The plugin comes first so that its libs take precedence over the base xrt ones.
+symlinkJoin {
+  pname = "xrt-amdxdna";
+  inherit (xrt) version;
+
+  paths = [
+    xrt-plugin-amdxdna
+    xrt
+  ];
+
+  meta = xrt-plugin-amdxdna.meta // {
+    description = "Xilinx Runtime with AMD XDNA NPU support for Ryzen AI";
+  };
+}
