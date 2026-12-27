From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] libretro.gearboy: init at 3.8.24
Date: Sun, 27 Dec 2026 02:53:39 +0000
Message-ID: <607871.patch.73a40b72438a@nixpkgs.nixlore.dev>
In-Reply-To: <607871@nixpkgs.nixlore.dev>
References: <607871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607871/commits/73a40b72438a9b7cafd82eaec1a1a203601248ca
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 .../li/libretroPackages/cores/gearboy.nix     | 43 +++++++++++++++++++
 pkgs/by-name/li/libretroPackages/packages.nix |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/li/libretroPackages/cores/gearboy.nix

diff --git a/pkgs/by-name/li/libretroPackages/cores/gearboy.nix b/pkgs/by-name/li/libretroPackages/cores/gearboy.nix
new file mode 100644
index 000000000000..585bd8f79716
--- /dev/null
+++ b/pkgs/by-name/li/libretroPackages/cores/gearboy.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+  nix-update-script,
+}:
+
+mkLibretroCore (finalAttrs: {
+  core = "gearboy";
+  version = "3.8.24";
+
+  src = fetchFromGitHub {
+    owner = "drhelius";
+    repo = "Gearboy";
+    tag = finalAttrs.version;
+    hash = "sha256-885qrcciAVn8Xnr+A/yqX7SJhuh6RALzpOruVU28znw=";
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
+  # Old releases are tagged gearboy-<version>
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^([0-9.]+)$"
+    ];
+  };
+
+  meta = {
+    description = "Game Boy, Game Boy Color and Super Game Boy emulator core for libretro";
+    homepage = "https://github.com/drhelius/Gearboy";
+    license = lib.licenses.gpl3Plus;
+  };
+})
diff --git a/pkgs/by-name/li/libretroPackages/packages.nix b/pkgs/by-name/li/libretroPackages/packages.nix
index 65ef8f3e8a57..13ed370ed74c 100644
--- a/pkgs/by-name/li/libretroPackages/packages.nix
+++ b/pkgs/by-name/li/libretroPackages/packages.nix
@@ -86,6 +86,8 @@ lib.makeScope newScope (self: {
 
   genesis-plus-gx = self.callPackage ./cores/genesis-plus-gx.nix { };
 
+  gearboy = self.callPackage ./cores/gearboy.nix { };
+
   gearcoleco = self.callPackage ./cores/gearcoleco.nix { };
 
   gearsystem = self.callPackage ./cores/gearsystem.nix { };
