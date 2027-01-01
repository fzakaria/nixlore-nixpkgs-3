From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.chailove: init at 2.2.0
Date: Fri, 01 Jan 2027 14:16:21 +0000
Message-ID: <610164.patch.a58d3ab12e20@nixpkgs.nixlore.dev>
In-Reply-To: <610164@nixpkgs.nixlore.dev>
References: <610164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610164/commits/a58d3ab12e202b8ea90a416ea3e045809f5c2846
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 .../li/libretroPackages/cores/chailove.nix    | 34 +++++++++++++++++++
 pkgs/by-name/li/libretroPackages/packages.nix |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/li/libretroPackages/cores/chailove.nix

diff --git a/pkgs/by-name/li/libretroPackages/cores/chailove.nix b/pkgs/by-name/li/libretroPackages/cores/chailove.nix
new file mode 100644
index 000000000000..3155711474da
--- /dev/null
+++ b/pkgs/by-name/li/libretroPackages/cores/chailove.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+  nix-update-script,
+}:
+mkLibretroCore (finalAttrs: {
+  core = "chailove";
+  version = "2.2.0";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "ChaiLove";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-NZLDZyROlIHUw1vsXpMnc7DoXantRfzoOiRkGLd6N1U=";
+    fetchSubmodules = true;
+  };
+
+  makefile = "Makefile";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "ChaiScript game framework for libretro";
+    homepage = "https://github.com/libretro/ChaiLove";
+    changelog = "https://github.com/libretro/ChaiLove/releases/tag/v${finalAttrs.version}";
+    license = with lib.licenses; [
+      bsd3 # ChaiScript
+      isc # TinySHA1
+      mit
+      zlib # PhysFS, pntr
+    ];
+  };
+})
diff --git a/pkgs/by-name/li/libretroPackages/packages.nix b/pkgs/by-name/li/libretroPackages/packages.nix
index 5ce86bb90d70..ae012abc2f09 100644
--- a/pkgs/by-name/li/libretroPackages/packages.nix
+++ b/pkgs/by-name/li/libretroPackages/packages.nix
@@ -60,6 +60,8 @@ lib.makeScope newScope (self: {
 
   cemu = self.callPackage ./cores/cemu.nix { };
 
+  chailove = self.callPackage ./cores/chailove.nix { };
+
   citra = self.callPackage ./cores/citra.nix { };
 
   craft = self.callPackage ./cores/craft.nix { };
