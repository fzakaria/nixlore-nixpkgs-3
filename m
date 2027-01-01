From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.mojozork: init at 0-unstable-2026-09-14
Date: Fri, 01 Jan 2027 12:52:04 +0000
Message-ID: <610137.patch.cef6dee8ffbc@nixpkgs.nixlore.dev>
In-Reply-To: <610137@nixpkgs.nixlore.dev>
References: <610137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610137/commits/cef6dee8ffbc28142bb69f4e1421156bc2969d67
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 .../li/libretroPackages/cores/mojozork.nix    | 27 +++++++++++++++++++
 pkgs/by-name/li/libretroPackages/packages.nix |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/li/libretroPackages/cores/mojozork.nix

diff --git a/pkgs/by-name/li/libretroPackages/cores/mojozork.nix b/pkgs/by-name/li/libretroPackages/cores/mojozork.nix
new file mode 100644
index 000000000000..8d5de2441219
--- /dev/null
+++ b/pkgs/by-name/li/libretroPackages/cores/mojozork.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  fetchFromGitHub,
+  cmake,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "mojozork";
+  version = "0-unstable-2026-09-14";
+
+  src = fetchFromGitHub {
+    owner = "icculus";
+    repo = "mojozork";
+    rev = "ff7e00742a00acec8e175ddefb97520fb270df2d";
+    hash = "sha256-AEqQMPjmqSdcbrsX6MvyOIhqUc64692wi6IO3C5jifw=";
+  };
+
+  extraNativeBuildInputs = [ cmake ];
+  makefile = "Makefile";
+  cmakeFlags = [ (lib.cmakeBool "LIBRETRO" true) ];
+
+  meta = {
+    description = "Infocom Z-Machine emulator core for libretro";
+    homepage = "https://github.com/icculus/mojozork";
+    license = lib.licenses.zlib;
+  };
+}
diff --git a/pkgs/by-name/li/libretroPackages/packages.nix b/pkgs/by-name/li/libretroPackages/packages.nix
index be167d5ba850..4afd93eddbff 100644
--- a/pkgs/by-name/li/libretroPackages/packages.nix
+++ b/pkgs/by-name/li/libretroPackages/packages.nix
@@ -156,6 +156,8 @@ lib.makeScope newScope (self: {
 
   mgba = self.callPackage ./cores/mgba.nix { };
 
+  mojozork = self.callPackage ./cores/mojozork.nix { };
+
   mrboom = self.callPackage ./cores/mrboom.nix { };
 
   mupen64plus = self.callPackage ./cores/mupen64plus.nix { };
