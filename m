From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/52] libretro.skyemu: init at 0-unstable-2026-12-20
Date: Sun, 04 Oct 2026 18:43:57 +0000
Message-ID: <570239.patch.3acc79bf52d2@nixpkgs.nixlore.dev>
In-Reply-To: <570239@nixpkgs.nixlore.dev>
References: <570239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570239/commits/3acc79bf52d2aac60f9da16c1ca646ce93b77567
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 .../li/libretroPackages/cores/skyemu.nix      | 39 +++++++++++++++++++
 pkgs/by-name/li/libretroPackages/packages.nix |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/li/libretroPackages/cores/skyemu.nix

diff --git a/pkgs/by-name/li/libretroPackages/cores/skyemu.nix b/pkgs/by-name/li/libretroPackages/cores/skyemu.nix
new file mode 100644
index 000000000000..ff736fbddc02
--- /dev/null
+++ b/pkgs/by-name/li/libretroPackages/cores/skyemu.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  cmake,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore (finalAttrs: {
+  core = "skyemu";
+  version = "0-unstable-2026-12-20";
+
+  src = fetchFromGitHub {
+    owner = "skylersaleh";
+    repo = "SkyEmu";
+    rev = "c40cef7797143a37ae57dc771cd32899e02191f9";
+    hash = "sha256-F4jlPW76Nc7LNAUlA0NF5nT72ockaM52CcYUQUmALYM=";
+  };
+
+  extraNativeBuildInputs = [ cmake ];
+  makefile = "Makefile";
+  makeFlags = [ "skyemu_libretro" ];
+  cmakeFlags = [
+    (lib.cmakeBool "RETRO_CORE_ONLY" true)
+    # Otherwise read with git, the core reports "(Modified Local Build)"
+    (lib.cmakeFeature "GIT_COMMIT_HASH" (lib.substring 0 7 finalAttrs.src.rev))
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    (lib.cmakeFeature "CMAKE_OSX_ARCHITECTURES" stdenv.hostPlatform.darwinArch)
+  ];
+
+  meta = {
+    description = "Game Boy, Game Boy Color, Game Boy Advance and DS emulator core for libretro";
+    homepage = "https://github.com/skylersaleh/SkyEmu";
+    license = with lib.licenses; [
+      mit
+      bsd2 # DraStic BIOS
+    ];
+  };
+})
diff --git a/pkgs/by-name/li/libretroPackages/packages.nix b/pkgs/by-name/li/libretroPackages/packages.nix
index 376b7427ed50..d030862e2ed5 100644
--- a/pkgs/by-name/li/libretroPackages/packages.nix
+++ b/pkgs/by-name/li/libretroPackages/packages.nix
@@ -197,6 +197,8 @@ lib.makeScope newScope (self: {
 
   scummvm = self.callPackage ./cores/scummvm.nix { };
 
+  skyemu = self.callPackage ./cores/skyemu.nix { };
+
   smsplus-gx = self.callPackage ./cores/smsplus-gx.nix { };
 
   snes9x = self.callPackage ./cores/snes9x.nix { };
