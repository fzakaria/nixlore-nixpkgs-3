From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libretro.px68k: init at 0-unstable-2026-12-09
Date: Sun, 27 Dec 2026 02:23:59 +0000
Message-ID: <607865.patch.a428052697c0@nixpkgs.nixlore.dev>
In-Reply-To: <607865@nixpkgs.nixlore.dev>
References: <607865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607865/commits/a428052697c0068c7bae4a0b2e614e22439393d6
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 .../li/libretroPackages/cores/px68k.nix       | 29 +++++++++++++++++++
 pkgs/by-name/li/libretroPackages/packages.nix |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/li/libretroPackages/cores/px68k.nix

diff --git a/pkgs/by-name/li/libretroPackages/cores/px68k.nix b/pkgs/by-name/li/libretroPackages/cores/px68k.nix
new file mode 100644
index 000000000000..934dccbe5d9b
--- /dev/null
+++ b/pkgs/by-name/li/libretroPackages/cores/px68k.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "px68k";
+  version = "0-unstable-2026-12-09";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "px68k-libretro";
+    rev = "d61c37ba7d744137642d0f871fd2296ac3337527";
+    hash = "sha256-kzBvgMf+OmdzlXB/WyKlnK7bkJLyN3NVSabf4xxzp+8=";
+  };
+
+  # Use the deployment target of nixpkgs
+  postPatch = ''
+    substituteInPlace Makefile.libretro \
+      --replace-fail '-mmacosx-version-min=10.7' ""
+  '';
+
+  meta = {
+    description = "Port of PX68K to libretro (Sharp X68000)";
+    homepage = "https://github.com/libretro/px68k-libretro";
+    # GPL-2.0 with fmgen, non-commercial clause
+    license = lib.licenses.unfreeRedistributable;
+  };
+}
diff --git a/pkgs/by-name/li/libretroPackages/packages.nix b/pkgs/by-name/li/libretroPackages/packages.nix
index 65ef8f3e8a57..207294babbf0 100644
--- a/pkgs/by-name/li/libretroPackages/packages.nix
+++ b/pkgs/by-name/li/libretroPackages/packages.nix
@@ -173,6 +173,8 @@ lib.makeScope newScope (self: {
 
   puae2021 = self.callPackage ./cores/puae2021.nix { };
 
+  px68k = self.callPackage ./cores/px68k.nix { };
+
   quicknes = self.callPackage ./cores/quicknes.nix { };
 
   same_cdi = self.callPackage ./cores/same_cdi.nix { }; # the name is not a typo
