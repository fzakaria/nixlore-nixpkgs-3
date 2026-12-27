From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.craft: init at 0-unstable-2026-09-20
Date: Sun, 27 Dec 2026 05:02:50 +0000
Message-ID: <607921.patch.3482ac942e29@nixpkgs.nixlore.dev>
In-Reply-To: <607921@nixpkgs.nixlore.dev>
References: <607921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607921/commits/3482ac942e295160cefbfd7ed8c51981722bd393
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 .../li/libretroPackages/cores/craft.nix       | 28 +++++++++++++++++++
 pkgs/by-name/li/libretroPackages/packages.nix |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/li/libretroPackages/cores/craft.nix

diff --git a/pkgs/by-name/li/libretroPackages/cores/craft.nix b/pkgs/by-name/li/libretroPackages/cores/craft.nix
new file mode 100644
index 000000000000..2606196222ff
--- /dev/null
+++ b/pkgs/by-name/li/libretroPackages/cores/craft.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  fetchFromGitHub,
+  libGL,
+  mkLibretroCore,
+}:
+mkLibretroCore (finalAttrs: {
+  core = "craft";
+  version = "0-unstable-2026-09-20";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "Craft";
+    rev = "f30e7b4b1d1406c750a504583adf0cc88449a699";
+    hash = "sha256-A0ivBlUxafckWxC1RHp4yZF7lF5SoTVyDtgY59SumyU=";
+  };
+
+  extraBuildInputs = [ libGL ];
+
+  # Otherwise read with git describe, the core reports an empty version
+  makeFlags = [ "GIT_VERSION=${lib.substring 0 7 finalAttrs.src.rev}" ];
+
+  meta = {
+    description = "Port of Craft, a simple Minecraft clone, to libretro";
+    homepage = "https://github.com/libretro/Craft";
+    license = lib.licenses.mit;
+  };
+})
diff --git a/pkgs/by-name/li/libretroPackages/packages.nix b/pkgs/by-name/li/libretroPackages/packages.nix
index 65ef8f3e8a57..0fb8a87679eb 100644
--- a/pkgs/by-name/li/libretroPackages/packages.nix
+++ b/pkgs/by-name/li/libretroPackages/packages.nix
@@ -52,6 +52,8 @@ lib.makeScope newScope (self: {
 
   citra = self.callPackage ./cores/citra.nix { };
 
+  craft = self.callPackage ./cores/craft.nix { };
+
   desmume = self.callPackage ./cores/desmume.nix { };
 
   desmume2015 = self.callPackage ./cores/desmume2015.nix { };
