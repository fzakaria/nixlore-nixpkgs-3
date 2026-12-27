From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] libretro.geartowns: init at 1.0.15
Date: Sun, 27 Dec 2026 02:53:42 +0000
Message-ID: <607871.patch.99da3eef8b9d@nixpkgs.nixlore.dev>
In-Reply-To: <607871@nixpkgs.nixlore.dev>
References: <607871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607871/commits/99da3eef8b9d5a84f19753104c599188ad7e87df
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 .../li/libretroPackages/cores/geartowns.nix   | 32 +++++++++++++++++++
 pkgs/by-name/li/libretroPackages/packages.nix |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/li/libretroPackages/cores/geartowns.nix

diff --git a/pkgs/by-name/li/libretroPackages/cores/geartowns.nix b/pkgs/by-name/li/libretroPackages/cores/geartowns.nix
new file mode 100644
index 000000000000..8d9191faa78c
--- /dev/null
+++ b/pkgs/by-name/li/libretroPackages/cores/geartowns.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+  nix-update-script,
+}:
+
+mkLibretroCore (finalAttrs: {
+  core = "geartowns";
+  version = "1.0.15";
+
+  src = fetchFromGitHub {
+    owner = "drhelius";
+    repo = "Geartowns";
+    tag = finalAttrs.version;
+    hash = "sha256-gb+Yj8a3tXT1FG8IEakk0TcBwFp/IPsK5N2yLDtO4Qk=";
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
+    description = "Fujitsu FM Towns emulator core for libretro";
+    homepage = "https://github.com/drhelius/Geartowns";
+    license = lib.licenses.gpl3Plus;
+  };
+})
diff --git a/pkgs/by-name/li/libretroPackages/packages.nix b/pkgs/by-name/li/libretroPackages/packages.nix
index ed69e405e7e0..7c40b2f5e7f1 100644
--- a/pkgs/by-name/li/libretroPackages/packages.nix
+++ b/pkgs/by-name/li/libretroPackages/packages.nix
@@ -96,6 +96,8 @@ lib.makeScope newScope (self: {
 
   gearsystem = self.callPackage ./cores/gearsystem.nix { };
 
+  geartowns = self.callPackage ./cores/geartowns.nix { };
+
   gpsp = self.callPackage ./cores/gpsp.nix { };
 
   gw = self.callPackage ./cores/gw.nix { };
