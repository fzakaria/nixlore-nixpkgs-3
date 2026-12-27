From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] libretro.geargrafx: init at 1.9.0
Date: Sun, 27 Dec 2026 02:53:40 +0000
Message-ID: <607871.patch.98097bc87728@nixpkgs.nixlore.dev>
In-Reply-To: <607871@nixpkgs.nixlore.dev>
References: <607871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607871/commits/98097bc87728408a5fe8cdfeddd408d7204880b0
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 .../li/libretroPackages/cores/geargrafx.nix   | 32 +++++++++++++++++++
 pkgs/by-name/li/libretroPackages/packages.nix |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/li/libretroPackages/cores/geargrafx.nix

diff --git a/pkgs/by-name/li/libretroPackages/cores/geargrafx.nix b/pkgs/by-name/li/libretroPackages/cores/geargrafx.nix
new file mode 100644
index 000000000000..6a2a2e2009e2
--- /dev/null
+++ b/pkgs/by-name/li/libretroPackages/cores/geargrafx.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+  nix-update-script,
+}:
+
+mkLibretroCore (finalAttrs: {
+  core = "geargrafx";
+  version = "1.9.0";
+
+  src = fetchFromGitHub {
+    owner = "drhelius";
+    repo = "Geargrafx";
+    tag = finalAttrs.version;
+    hash = "sha256-ysorJ6O+vNtmyMg9Wl367ZkpgZwmlOPEBFCb2dO9jFE=";
+  };
+
+  sourceRoot = "source/platforms/libretro";
+  makefile = "Makefile";
+
+  # Otherwise read with git describe, the core reports "undefined"
+  makeFlags = [ "GIT_VERSION=${finalAttrs.version}" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "PC Engine, TurboGrafx-16 and SuperGrafx emulator core for libretro";
+    homepage = "https://github.com/drhelius/Geargrafx";
+    license = lib.licenses.gpl3Plus;
+  };
+})
diff --git a/pkgs/by-name/li/libretroPackages/packages.nix b/pkgs/by-name/li/libretroPackages/packages.nix
index 13ed370ed74c..9479a5496b98 100644
--- a/pkgs/by-name/li/libretroPackages/packages.nix
+++ b/pkgs/by-name/li/libretroPackages/packages.nix
@@ -90,6 +90,8 @@ lib.makeScope newScope (self: {
 
   gearcoleco = self.callPackage ./cores/gearcoleco.nix { };
 
+  geargrafx = self.callPackage ./cores/geargrafx.nix { };
+
   gearsystem = self.callPackage ./cores/gearsystem.nix { };
 
   gpsp = self.callPackage ./cores/gpsp.nix { };
