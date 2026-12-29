From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.applewin: init at 0-unstable-2026-12-28
Date: Tue, 29 Dec 2026 13:35:18 +0000
Message-ID: <608929.patch.a5956da63636@nixpkgs.nixlore.dev>
In-Reply-To: <608929@nixpkgs.nixlore.dev>
References: <608929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608929/commits/a5956da6363615e67a462b9ad393bd225a85a46f
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 .../li/libretroPackages/cores/applewin.nix    | 38 +++++++++++++++++++
 pkgs/by-name/li/libretroPackages/packages.nix |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/li/libretroPackages/cores/applewin.nix

diff --git a/pkgs/by-name/li/libretroPackages/cores/applewin.nix b/pkgs/by-name/li/libretroPackages/cores/applewin.nix
new file mode 100644
index 000000000000..46931e92e40f
--- /dev/null
+++ b/pkgs/by-name/li/libretroPackages/cores/applewin.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  cmake,
+  fetchFromGitHub,
+  mkLibretroCore,
+  xxd,
+}:
+mkLibretroCore {
+  core = "applewin";
+  version = "0-unstable-2026-12-28";
+
+  src = fetchFromGitHub {
+    owner = "audetto";
+    repo = "AppleWin";
+    rev = "70cad20b2f603785f7871cf5dc14559a68097f36";
+    fetchSubmodules = true;
+    hash = "sha256-GnROJN/Ha8snESQSXKBFVr+jIxoqe0+YDrK4+4oH5Q0=";
+  };
+
+  extraNativeBuildInputs = [
+    cmake
+    xxd
+  ];
+  makefile = "Makefile";
+  makeFlags = [ "applewin_libretro" ];
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_LIBRETRO" true)
+    # The core has no option for a network card
+    (lib.cmakeBool "ENABLE_NETWORKING" false)
+  ];
+  postBuild = "cd source/frontends/libretro";
+
+  meta = {
+    description = "Port of AppleWin to libretro";
+    homepage = "https://github.com/audetto/AppleWin";
+    license = lib.licenses.gpl2Plus;
+  };
+}
diff --git a/pkgs/by-name/li/libretroPackages/packages.nix b/pkgs/by-name/li/libretroPackages/packages.nix
index d030862e2ed5..9850df8b27f2 100644
--- a/pkgs/by-name/li/libretroPackages/packages.nix
+++ b/pkgs/by-name/li/libretroPackages/packages.nix
@@ -6,6 +6,8 @@
 lib.makeScope newScope (self: {
   mkLibretroCore = self.callPackage ./mkLibretroCore.nix { };
 
+  applewin = self.callPackage ./cores/applewin.nix { };
+
   atari800 = self.callPackage ./cores/atari800.nix { };
 
   beetle-gba = self.callPackage ./cores/beetle-gba.nix { };
