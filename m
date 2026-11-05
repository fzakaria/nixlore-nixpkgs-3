From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] libretro.panda3ds: init at 0-unstable-2026-12-11
Date: Thu, 05 Nov 2026 21:30:32 +0000
Message-ID: <583792.patch.860ec58da5ea@nixpkgs.nixlore.dev>
In-Reply-To: <583792@nixpkgs.nixlore.dev>
References: <583792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583792/commits/860ec58da5ea7f2eb9f7fc234e6de4da0f4b4632
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 .../li/libretroPackages/cores/panda3ds.nix    | 46 +++++++++++++++++++
 pkgs/by-name/li/libretroPackages/packages.nix |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/li/libretroPackages/cores/panda3ds.nix

diff --git a/pkgs/by-name/li/libretroPackages/cores/panda3ds.nix b/pkgs/by-name/li/libretroPackages/cores/panda3ds.nix
new file mode 100644
index 000000000000..146a1f4d4376
--- /dev/null
+++ b/pkgs/by-name/li/libretroPackages/cores/panda3ds.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  cmake,
+  darwin,
+  fetchFromGitHub,
+  libx11,
+  mkLibretroCore,
+  SDL2,
+}:
+mkLibretroCore {
+  core = "panda3ds";
+  version = "0-unstable-2026-12-11";
+
+  src = fetchFromGitHub {
+    owner = "wheremyfoodat";
+    repo = "Panda3DS";
+    rev = "0e9550ec072e9236edb883349f97b96d60a24822";
+    fetchSubmodules = true;
+    hash = "sha256-MP7sfIxXp0+os3z82gbS9y7u0AxAKmO0FWywAn8+VGY=";
+  };
+
+  extraNativeBuildInputs = [
+    cmake
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.bootstrap_cmds ];
+  extraBuildInputs = [ SDL2 ] ++ lib.optionals stdenv.hostPlatform.isLinux [ libx11 ];
+  makefile = "Makefile";
+  makeFlags = [ "panda3ds_libretro" ];
+  cmakeFlags = [
+    # Same options as upstream's libretro builds, plus the system SDL2
+    (lib.cmakeBool "BUILD_LIBRETRO_CORE" true)
+    (lib.cmakeBool "ENABLE_DISCORD_RPC" false)
+    (lib.cmakeBool "ENABLE_LUAJIT" false)
+    (lib.cmakeBool "ENABLE_METAL" false)
+    (lib.cmakeBool "ENABLE_USER_BUILD" true)
+    (lib.cmakeBool "ENABLE_VULKAN" false)
+    (lib.cmakeBool "USE_SYSTEM_SDL2" true)
+  ];
+
+  meta = {
+    description = "Port of Panda3DS to libretro";
+    homepage = "https://github.com/wheremyfoodat/Panda3DS";
+    license = lib.licenses.gpl3Only;
+  };
+}
diff --git a/pkgs/by-name/li/libretroPackages/packages.nix b/pkgs/by-name/li/libretroPackages/packages.nix
index 9850df8b27f2..e1f8b32185c2 100644
--- a/pkgs/by-name/li/libretroPackages/packages.nix
+++ b/pkgs/by-name/li/libretroPackages/packages.nix
@@ -160,6 +160,8 @@ lib.makeScope newScope (self: {
 
   opera = self.callPackage ./cores/opera.nix { };
 
+  panda3ds = self.callPackage ./cores/panda3ds.nix { };
+
   parallel-n64 = self.callPackage ./cores/parallel-n64.nix { };
 
   pd777 = self.callPackage ./cores/pd777.nix { };
