From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.x16emu: init at 0-unstable-2026-12-23
Date: Fri, 01 Jan 2027 11:53:59 +0000
Message-ID: <610121.patch.129d73078fda@nixpkgs.nixlore.dev>
In-Reply-To: <610121@nixpkgs.nixlore.dev>
References: <610121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610121/commits/129d73078fda5188db24c92c164a770258fe85eb
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 .../li/libretroPackages/cores/x16emu.nix      | 34 +++++++++++++++++++
 pkgs/by-name/li/libretroPackages/packages.nix |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/li/libretroPackages/cores/x16emu.nix

diff --git a/pkgs/by-name/li/libretroPackages/cores/x16emu.nix b/pkgs/by-name/li/libretroPackages/cores/x16emu.nix
new file mode 100644
index 000000000000..2600ce32638f
--- /dev/null
+++ b/pkgs/by-name/li/libretroPackages/cores/x16emu.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore (finalAttrs: {
+  core = "x16emu";
+  version = "0-unstable-2026-12-23";
+
+  src = fetchFromGitHub {
+    owner = "WizzardSK";
+    repo = "x16emu-libretro";
+    rev = "9b492982f078cf3a16583380b485616e953d3ca6";
+    hash = "sha256-7ZhsvFTjlpnp+2hNYUCdGkkDL6EXYZOrfKSEAu2q1Hk=";
+  };
+
+  # Use the deployment target of nixpkgs
+  postPatch = ''
+    substituteInPlace Makefile.libretro \
+      --replace-fail '-mmacosx-version-min=10.13' ""
+  '';
+
+  makeFlags = [ "GIT_REV=${builtins.substring 0 7 finalAttrs.src.rev}" ];
+
+  meta = {
+    description = "Port of x16emu to libretro";
+    homepage = "https://github.com/WizzardSK/x16emu-libretro";
+    license = with lib.licenses; [
+      bsd2
+      bsd3 # ymfm
+      mit # miniz
+    ];
+  };
+})
diff --git a/pkgs/by-name/li/libretroPackages/packages.nix b/pkgs/by-name/li/libretroPackages/packages.nix
index be167d5ba850..9bc92640efad 100644
--- a/pkgs/by-name/li/libretroPackages/packages.nix
+++ b/pkgs/by-name/li/libretroPackages/packages.nix
@@ -289,6 +289,8 @@ lib.makeScope newScope (self: {
 
   x1 = self.callPackage ./cores/x1.nix { };
 
+  x16emu = self.callPackage ./cores/x16emu.nix { };
+
   yabause = self.callPackage ./cores/yabause.nix { };
 
   ymir = self.callPackage ./cores/ymir.nix { };
