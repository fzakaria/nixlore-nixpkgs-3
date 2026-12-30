From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.superbroswar: init at 0-unstable-2026-09-01
Date: Wed, 30 Dec 2026 14:05:01 +0000
Message-ID: <609445.patch.a814e6e40621@nixpkgs.nixlore.dev>
In-Reply-To: <609445@nixpkgs.nixlore.dev>
References: <609445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609445/commits/a814e6e40621d0a50f0ef0ae3fb6a02f8cf16fa8
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 .../libretroPackages/cores/superbroswar.nix   | 32 +++++++++++++++++++
 pkgs/by-name/li/libretroPackages/packages.nix |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/li/libretroPackages/cores/superbroswar.nix

diff --git a/pkgs/by-name/li/libretroPackages/cores/superbroswar.nix b/pkgs/by-name/li/libretroPackages/cores/superbroswar.nix
new file mode 100644
index 000000000000..030414e4f515
--- /dev/null
+++ b/pkgs/by-name/li/libretroPackages/cores/superbroswar.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "superbroswar";
+  version = "0-unstable-2026-09-01";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "superbroswar-libretro";
+    rev = "7f94e03163e1641ecd2a5703eb9ca7e1312b5e8d";
+    hash = "sha256-/pSILu0Er0LitM1h37fgn4tlqJNyjh81YNxRD4qwiLY=";
+    fetchSubmodules = true;
+  };
+
+  # fp.h is a header of the classic Mac OS
+  postPatch = ''
+    substituteInPlace dependencies/libpng/pngpriv.h \
+      --replace-fail "defined(__SC__) || defined(TARGET_OS_MAC)" "defined(__SC__)"
+  '';
+
+  # The bundled zlib defines fdopen to NULL on darwin
+  env.NIX_CFLAGS_COMPILE = "-Dfdopen=fdopen";
+
+  meta = {
+    description = "Port of Super Mario War to libretro";
+    homepage = "https://github.com/libretro/superbroswar-libretro";
+    license = lib.licenses.gpl2Plus;
+  };
+}
diff --git a/pkgs/by-name/li/libretroPackages/packages.nix b/pkgs/by-name/li/libretroPackages/packages.nix
index 4cd486923aef..519697a56edc 100644
--- a/pkgs/by-name/li/libretroPackages/packages.nix
+++ b/pkgs/by-name/li/libretroPackages/packages.nix
@@ -229,6 +229,8 @@ lib.makeScope newScope (self: {
 
   stella2014 = self.callPackage ./cores/stella2014.nix { };
 
+  superbroswar = self.callPackage ./cores/superbroswar.nix { };
+
   swanstation = self.callPackage ./cores/swanstation.nix { };
 
   tgbdual = self.callPackage ./cores/tgbdual.nix { };
