From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.retro8: init at 0-unstable-2026-04-20
Date: Wed, 30 Dec 2026 20:28:49 +0000
Message-ID: <609562.patch.f5d5f47cea88@nixpkgs.nixlore.dev>
In-Reply-To: <609562@nixpkgs.nixlore.dev>
References: <609562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609562/commits/f5d5f47cea88f4c4398f0cd92d4504c058183835
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 .../li/libretroPackages/cores/retro8.nix      | 24 +++++++++++++++++++
 pkgs/by-name/li/libretroPackages/packages.nix |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/li/libretroPackages/cores/retro8.nix

diff --git a/pkgs/by-name/li/libretroPackages/cores/retro8.nix b/pkgs/by-name/li/libretroPackages/cores/retro8.nix
new file mode 100644
index 000000000000..2b7d28a75dcd
--- /dev/null
+++ b/pkgs/by-name/li/libretroPackages/cores/retro8.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "retro8";
+  version = "0-unstable-2026-04-20";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "retro8";
+    rev = "ddc06a142398ee9755894b3f0bb17c8dc428151d";
+    hash = "sha256-AW6vxAinUhCSIygNEcXAfVYzPaxPdadJhoTD8DTQCDI=";
+  };
+
+  makefile = "Makefile";
+
+  meta = {
+    description = "Port of Retro8 to libretro";
+    homepage = "https://github.com/libretro/retro8";
+    license = lib.licenses.gpl3Only;
+  };
+}
diff --git a/pkgs/by-name/li/libretroPackages/packages.nix b/pkgs/by-name/li/libretroPackages/packages.nix
index 519697a56edc..6853ec3b9ae2 100644
--- a/pkgs/by-name/li/libretroPackages/packages.nix
+++ b/pkgs/by-name/li/libretroPackages/packages.nix
@@ -203,6 +203,8 @@ lib.makeScope newScope (self: {
 
   quicknes = self.callPackage ./cores/quicknes.nix { };
 
+  retro8 = self.callPackage ./cores/retro8.nix { };
+
   same_cdi = self.callPackage ./cores/same_cdi.nix { }; # the name is not a typo
 
   sameduck = self.callPackage ./cores/sameduck.nix { };
