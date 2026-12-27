From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] libretro.gearlynx: init at 1.2.42
Date: Sun, 27 Dec 2026 02:53:41 +0000
Message-ID: <607871.patch.42c5a733204a@nixpkgs.nixlore.dev>
In-Reply-To: <607871@nixpkgs.nixlore.dev>
References: <607871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607871/commits/42c5a733204a07c6dd89b011d3d55f18bab1a1d2
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 .../li/libretroPackages/cores/gearlynx.nix    | 37 +++++++++++++++++++
 pkgs/by-name/li/libretroPackages/packages.nix |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/li/libretroPackages/cores/gearlynx.nix

diff --git a/pkgs/by-name/li/libretroPackages/cores/gearlynx.nix b/pkgs/by-name/li/libretroPackages/cores/gearlynx.nix
new file mode 100644
index 000000000000..d355cdaac138
--- /dev/null
+++ b/pkgs/by-name/li/libretroPackages/cores/gearlynx.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+  nix-update-script,
+}:
+
+mkLibretroCore (finalAttrs: {
+  core = "gearlynx";
+  version = "1.2.42";
+
+  src = fetchFromGitHub {
+    owner = "drhelius";
+    repo = "Gearlynx";
+    tag = finalAttrs.version;
+    hash = "sha256-YWhcgIqMzAmmOXKimdDjnqEveG17N6fBKQbm8POxnVs=";
+  };
+
+  sourceRoot = "source/platforms/libretro";
+  makefile = "Makefile";
+
+  # Otherwise read with git describe, the core reports "undefined"
+  makeFlags = [ "GIT_VERSION=${finalAttrs.version}" ];
+
+  # The libretro Makefile writes object files outside sourceRoot.
+  postPatch = ''
+    chmod -R u+w ../../src ../shared/dependencies/miniz
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Atari Lynx emulator core for libretro";
+    homepage = "https://github.com/drhelius/Gearlynx";
+    license = lib.licenses.gpl3Plus;
+  };
+})
diff --git a/pkgs/by-name/li/libretroPackages/packages.nix b/pkgs/by-name/li/libretroPackages/packages.nix
index 9479a5496b98..ed69e405e7e0 100644
--- a/pkgs/by-name/li/libretroPackages/packages.nix
+++ b/pkgs/by-name/li/libretroPackages/packages.nix
@@ -92,6 +92,8 @@ lib.makeScope newScope (self: {
 
   geargrafx = self.callPackage ./cores/geargrafx.nix { };
 
+  gearlynx = self.callPackage ./cores/gearlynx.nix { };
+
   gearsystem = self.callPackage ./cores/gearsystem.nix { };
 
   gpsp = self.callPackage ./cores/gpsp.nix { };
