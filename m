From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.eka2l1: init at 0-unstable-2026-12-23
Date: Wed, 30 Dec 2026 00:27:56 +0000
Message-ID: <609215.patch.baa8dcd78069@nixpkgs.nixlore.dev>
In-Reply-To: <609215@nixpkgs.nixlore.dev>
References: <609215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609215/commits/baa8dcd78069919db72da92db7b8b84441b53029
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 .../li/libretroPackages/cores/eka2l1.nix      | 72 +++++++++++++++++++
 pkgs/by-name/li/libretroPackages/packages.nix |  2 +
 2 files changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/li/libretroPackages/cores/eka2l1.nix

diff --git a/pkgs/by-name/li/libretroPackages/cores/eka2l1.nix b/pkgs/by-name/li/libretroPackages/cores/eka2l1.nix
new file mode 100644
index 000000000000..d0008faf1334
--- /dev/null
+++ b/pkgs/by-name/li/libretroPackages/cores/eka2l1.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  stdenv,
+  cmake,
+  fetchFromGitHub,
+  libuv,
+  mkLibretroCore,
+  nasm,
+  soundfont-generaluser-gs,
+  unstableGitUpdater,
+  # Whether to keep the bundled MIDI sound banks, which are not free
+  enableUnfree ? false,
+}:
+mkLibretroCore {
+  core = "eka2l1";
+  version = "0-unstable-2026-12-23";
+
+  src = fetchFromGitHub {
+    owner = "WizzardSK";
+    repo = "eka2l1-libretro";
+    rev = "1afc5f9d4c5cb83bd988e1da70c62886ff3850c0";
+    fetchSubmodules = true;
+    hash = "sha256-i9owTIs6hI+o1YpGqhLZq/WWFR7kBPs+40kVtuEmUwY=";
+  };
+
+  postPatch = ''
+    patchShebangs src/external/ffmpeg
+
+    # On darwin, CMake already has the SDK path, which the xcrun of nixpkgs does not accept, and there is no gcc
+    substituteInPlace src/external/ffmpeg/CMakeLists.txt \
+      --replace-fail 'COMMAND xcrun --sdk "''${ffmpeg_sdk_hint}" --show-sdk-path' 'COMMAND echo "''${ffmpeg_sdk_hint}"' \
+      --replace-fail '--target-os=darwin' '--target-os=darwin "--host-cc=''${CMAKE_C_COMPILER}"'
+
+    # FFmpeg would take the ARCH that mkLibretroCore gives to make, and leave out its assembly
+    substituteInPlace src/external/ffmpeg/CMakeLists.txt \
+      --replace-fail 'set -eu\n' 'set -eu\nunset MAKEFLAGS\n'
+  ''
+  + lib.optionalString (!enableUnfree) ''
+
+    # The bundled MIDI sound banks are not free: one is from a Nokia firmware, the other has no known source
+    rm src/emu/drivers/resources/defaultbank.{hsb,sf2}
+    cp src/external/miniBAE/minibae/banks/patches/patches.hsb src/emu/drivers/resources/defaultbank.hsb
+    substituteInPlace src/emu/config/include/config/{config.h,options.inl} src/emu/config/src/config.cpp \
+      --replace-fail "resources/defaultbank.sf2" "${soundfont-generaluser-gs}/share/soundfonts/GeneralUser-GS.sf2"
+  '';
+
+  extraNativeBuildInputs = [ cmake ] ++ lib.optionals stdenv.hostPlatform.isx86_64 [ nasm ];
+
+  makefile = "Makefile";
+  makeFlags = [ "eka2l1_libretro" ];
+  cmakeFlags = [
+    (lib.cmakeBool "CI" true)
+    (lib.cmakeBool "EKA2L1_SCRIPTING_LUA" false)
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_LIBUV" "${libuv.src}")
+  ];
+  postBuild = "cd bin";
+
+  passthru.updateScript = unstableGitUpdater {
+    branch = "libretro";
+    hardcodeZeroVersion = true;
+  };
+
+  meta = {
+    description = "Port of EKA2L1, the Symbian OS and N-Gage emulator, to libretro";
+    homepage = "https://github.com/WizzardSK/eka2l1-libretro";
+    license = [ lib.licenses.gpl3Plus ] ++ lib.optional enableUnfree lib.licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryFirmware # Symbian libraries for the emulated phone
+    ];
+  };
+}
diff --git a/pkgs/by-name/li/libretroPackages/packages.nix b/pkgs/by-name/li/libretroPackages/packages.nix
index 90d9b0a125b9..97ad72866b61 100644
--- a/pkgs/by-name/li/libretroPackages/packages.nix
+++ b/pkgs/by-name/li/libretroPackages/packages.nix
@@ -70,6 +70,8 @@ lib.makeScope newScope (self: {
 
   eightyone = self.callPackage ./cores/eightyone.nix { };
 
+  eka2l1 = self.callPackage ./cores/eka2l1.nix { };
+
   emuscv = self.callPackage ./cores/emuscv.nix { };
 
   fbalpha2012 = self.callPackage ./cores/fbalpha2012.nix { };
