From: "JohnMolotov" <johnmolotov@cryptolab.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] xrt: init at 2.21.75
Date: Mon, 27 Apr 2026 01:42:12 +0000
Message-ID: <513841.patch.06ec23785a78@nixpkgs.nixlore.dev>
In-Reply-To: <513841@nixpkgs.nixlore.dev>
References: <513841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513841/commits/06ec23785a7828dcb3172c9a003a70445869c4fd
X-GitHub-Login: JohnMolotov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../xrt/aiebu-remove-build-version-date.patch |  28 +++
 pkgs/by-name/xr/xrt/package.nix               | 182 ++++++++++++++++++
 2 files changed, 210 insertions(+)
 create mode 100644 pkgs/by-name/xr/xrt/aiebu-remove-build-version-date.patch
 create mode 100644 pkgs/by-name/xr/xrt/package.nix

diff --git a/pkgs/by-name/xr/xrt/aiebu-remove-build-version-date.patch b/pkgs/by-name/xr/xrt/aiebu-remove-build-version-date.patch
new file mode 100644
index 000000000000..74d47d49ea15
--- /dev/null
+++ b/pkgs/by-name/xr/xrt/aiebu-remove-build-version-date.patch
@@ -0,0 +1,28 @@
+--- a/src/runtime_src/core/common/aiebu/cmake/config/version.json.in
++++ b/src/runtime_src/core/common/aiebu/cmake/config/version.json.in
+@@ -1,6 +1,5 @@
+ {
+   "BUILD_VERSION" : "@AIEBU_VERSION_STRING@",
+-  "BUILD_VERSION_DATE" : "@AIEBU_DATE_RFC@",
+   "BUILD_BRANCH" : "@AIEBU_BRANCH@",
+   "VERSION_HASH" : "@AIEBU_HASH@",
+   "VERSION_HASH_DATE" : "@AIEBU_HASH_DATE@"
+--- a/src/runtime_src/core/common/aiebu/cmake/version.cmake
++++ b/src/runtime_src/core/common/aiebu/cmake/version.cmake
+@@ -72,16 +72,6 @@
+ 
+ endif(DEFINED ENV{DK_ROOT})
+ 
+-# Get the build date RFC format
+-execute_process(
+-  COMMAND date -R
+-  WORKING_DIRECTORY ${PROJECT_SOURCE_DIR}
+-  OUTPUT_VARIABLE AIEBU_DATE_RFC
+-  OUTPUT_STRIP_TRAILING_WHITESPACE
+-)
+-
+-string(TIMESTAMP AIEBU_DATE "%Y-%m-%d %H:%M:%S")
+-
+ configure_file(
+   ${AIEBU_SOURCE_DIR}/cmake/config/version.h.in
+   ${PROJECT_BINARY_DIR}/${CMAKE_INSTALL_LIBDIR}/gen/version.h
diff --git a/pkgs/by-name/xr/xrt/package.nix b/pkgs/by-name/xr/xrt/package.nix
new file mode 100644
index 000000000000..89171866e5ed
--- /dev/null
+++ b/pkgs/by-name/xr/xrt/package.nix
@@ -0,0 +1,182 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch2,
+
+  # nativeBuildInputs
+  cmake,
+  pkg-config,
+  gitMinimal,
+
+  # buildInputs
+  boost,
+  curl,
+  libdrm,
+  libsystemtap,
+  libuuid,
+  libxml2,
+  ncurses,
+  ocl-icd,
+  opencl-headers,
+  openssl,
+  protobuf,
+  rapidjson,
+  systemd,
+  yaml-cpp,
+
+  # nativeInstallCheckInputs
+  pkgConfigCheckHook,
+  versionCheckHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xrt";
+  version = "2.21.75";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "Xilinx";
+    repo = "XRT";
+    tag = finalAttrs.version;
+    fetchSubmodules = true;
+    hash = "sha256-sujiSRZuIelhvUew7yeCfApAmp/Pf2+F38KO9cxI2HE=";
+  };
+
+  patches = [
+    # Allow passing the distribution (LINUX_FLAVOR) instead of reading /etc/os-release
+    (fetchpatch2 {
+      name = "allow-overriding-linux-flavor.patch";
+      url = "https://github.com/Xilinx/XRT/commit/77d7a16ae16c5067a81b9a635e159d81052155f6.patch?full_index=1";
+      hash = "sha256-IuXV1l+FeIUT9ofPTmXrK4Cyd4TIfGjdVOGkluCOh5g=";
+    })
+    # Reproducible builds: take the build date from SOURCE_DATE_EPOCH instead of `date -R`
+    (fetchpatch2 {
+      name = "use-cmake-timestamp.patch";
+      url = "https://github.com/Xilinx/XRT/commit/ce7173e9d55304b9fcc7d0f62e09d9ea702b8797.patch?full_index=1";
+      hash = "sha256-sH3NBE/juEAxASDoo9C9w4hJO9ko+IpETU2thlx64hI=";
+    })
+    # Add the XRT_ENABLE_DKMS option, to not install the Alveo kernel driver sources
+    (fetchpatch2 {
+      name = "cmake-option-to-disable-dkms.patch";
+      url = "https://github.com/Xilinx/XRT/commit/c2fbc98810850f22c78e3a90ab2c3c2910d55898.patch?full_index=1";
+      hash = "sha256-oVAR0nRL7n/eW+VfD8LEwTe7baacCNsZNnZCgVZ3JL0=";
+    })
+    # Add the XRT_INSTALL_STATIC_LIBRARY option, to not install the static libraries
+    (fetchpatch2 {
+      name = "cmake-option-to-disable-static-libraries.patch";
+      url = "https://github.com/Xilinx/XRT/commit/811d73a6835616bb47923740fd5dca1dc46a8ed2.patch?full_index=1";
+      hash = "sha256-gitXEUVQshbcu5a9LcF9DESiWa5uh/jJGxOvkf73np4=";
+    })
+    # Reproducible builds: drop the build date from the aiebu version info.
+    # Backport of Xilinx/aiebu 0996b40 to the aiebu version bundled with this XRT release.
+    ./aiebu-remove-build-version-date.patch
+  ];
+
+  # The aiebu utilities are linked with `-static`, which would require a static glibc, boost and
+  # libstdc++. Upstream already gates that on AIEBU_UPSTREAM ("upstreaming does not allow
+  # statically linked executables"), but ties it to a full XRT_UPSTREAM build, which drops the
+  # XDP profiling plugins. Just turn it on.
+  postPatch = ''
+    substituteInPlace src/runtime_src/core/common/CMakeLists.txt \
+      --replace-fail \
+        'set(AIEBU_UPSTREAM ''${XRT_UPSTREAM})' \
+        'set(AIEBU_UPSTREAM 1)'
+  ''
+  # A handful of install destinations are hardcoded to absolute FHS paths, which CMake then
+  # installs *below* the prefix (`$out/nix/store/...-xrt/etc/OpenCL`). Make them relative so
+  # that they land where they belong.
+  + ''
+    substituteInPlace src/CMake/icd.cmake \
+      --replace-fail \
+        '"/etc/OpenCL/vendors"' \
+        '"etc/OpenCL/vendors"'
+
+    substituteInPlace \
+        src/runtime_src/core/tools/xbflash2/CMakeLists.txt \
+        src/runtime_src/core/pcie/tools/xbflash.qspi/CMakeLists.txt \
+      --replace-fail \
+        '"/usr/local/bin"' \
+        '"bin"'
+  ''
+  # The emulation flow (which provides the `xrt_hwemu` target) is only built on x86_64, but the
+  # XDP hw-emulation profiling plugins depend on `xrt_hwemu` unconditionally on Linux, breaking
+  # CMake configuration on other platforms.
+  # Drop them, mirroring the emulation gating in core/pcie/CMakeLists.txt.
+  + lib.optionalString (!stdenv.hostPlatform.isx86_64) ''
+    substituteInPlace src/runtime_src/xdp/profile/plugin/CMakeLists.txt \
+      --replace-fail \
+        "add_subdirectory(device_offload/hw_emu)" \
+        ""
+
+    substituteInPlace src/runtime_src/xdp/profile/plugin/pl_deadlock/CMakeLists.txt \
+      --replace-fail \
+        "if (NOT WIN32)" \
+        'if (NOT WIN32 AND ''${CMAKE_SYSTEM_PROCESSOR} STREQUAL "x86_64")'
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    gitMinimal
+    pkg-config
+  ];
+
+  buildInputs = [
+    boost
+    curl
+    libdrm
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
+  cmakeDir = "../src";
+
+  cmakeFlags = [
+    # XRT derives its own install directories by appending CMAKE_INSTALL_*DIR to the prefix, so
+    # the absolute values set by the cmake setup hook would install everything into `$out/$out`.
+    (lib.cmakeFeature "CMAKE_INSTALL_BINDIR" "bin")
+    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
+    (lib.cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" "include")
+    # abseil (pulled in through protobuf) requires C++20, but XRT defaults to C++17
+    (lib.cmakeFeature "CMAKE_CXX_STANDARD" "20")
+    (lib.cmakeFeature "LINUX_FLAVOR" "nixos")
+    # The Alveo kernel modules (xocl, xclmgmt) are not packaged; do not install their DKMS sources
+    (lib.cmakeBool "XRT_ENABLE_DKMS" false)
+    (lib.cmakeBool "XRT_INSTALL_STATIC_LIBRARY" false)
+    # XRT_VERSION_PATCH is reset by `project(xrt)`, so it has to be passed as XRT_BUILD_NUMBER.
+    # Without it the libraries end up versioned 2.21.0 instead of 2.21.75.
+    (lib.cmakeFeature "XRT_BUILD_NUMBER" (lib.versions.patch finalAttrs.version))
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    pkgConfigCheckHook
+    versionCheckHook
+  ];
+  versionCheckProgram = "${placeholder "out"}/bin/unwrapped/xrt-smi";
+  pkgConfigModules = [ "xrt" ];
+
+  meta = {
+    description = "Xilinx Runtime for FPGA/ACAP devices";
+    homepage = "https://github.com/Xilinx/XRT";
+    changelog = "https://github.com/Xilinx/XRT/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      anthonyroussel
+      JohnMolotov
+    ];
+    platforms = lib.platforms.linux;
+    inherit (finalAttrs) pkgConfigModules;
+  };
+})
