From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libretro.quasi88: init at 0-unstable-2026-12-14
Date: Sun, 27 Dec 2026 02:24:00 +0000
Message-ID: <607865.patch.442bb8144f63@nixpkgs.nixlore.dev>
In-Reply-To: <607865@nixpkgs.nixlore.dev>
References: <607865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607865/commits/442bb8144f6372aca8f238f5f5f2f9650553f60c
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 .../li/libretroPackages/cores/quasi88.nix     | 27 +++++++++++++++++++
 pkgs/by-name/li/libretroPackages/packages.nix |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/li/libretroPackages/cores/quasi88.nix

diff --git a/pkgs/by-name/li/libretroPackages/cores/quasi88.nix b/pkgs/by-name/li/libretroPackages/cores/quasi88.nix
new file mode 100644
index 000000000000..0e99a2e530af
--- /dev/null
+++ b/pkgs/by-name/li/libretroPackages/cores/quasi88.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "quasi88";
+  version = "0-unstable-2026-12-14";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "quasi88-libretro";
+    rev = "f1a4c794db12206c8b399e95b3a4285ca3a05443";
+    hash = "sha256-a/QZ0Fo3ygbdheSzgK7i+qdV6gwudKE3EIMmQ4CpXU8=";
+  };
+
+  makefile = "Makefile";
+
+  hardeningDisable = [ "format" ];
+
+  meta = {
+    description = "Port of QUASI88 to libretro (NEC PC-8801)";
+    homepage = "https://github.com/libretro/quasi88-libretro";
+    # BSD-3-Clause with fmgen and MAME sound code, non-commercial clauses
+    license = lib.licenses.unfreeRedistributable;
+  };
+}
diff --git a/pkgs/by-name/li/libretroPackages/packages.nix b/pkgs/by-name/li/libretroPackages/packages.nix
index 207294babbf0..8f47baed7dd3 100644
--- a/pkgs/by-name/li/libretroPackages/packages.nix
+++ b/pkgs/by-name/li/libretroPackages/packages.nix
@@ -175,6 +175,8 @@ lib.makeScope newScope (self: {
 
   px68k = self.callPackage ./cores/px68k.nix { };
 
+  quasi88 = self.callPackage ./cores/quasi88.nix { };
+
   quicknes = self.callPackage ./cores/quicknes.nix { };
 
   same_cdi = self.callPackage ./cores/same_cdi.nix { }; # the name is not a typo
