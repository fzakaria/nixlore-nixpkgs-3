From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.openlara: init at 0-unstable-2026-06-24
Date: Sun, 27 Dec 2026 11:55:43 +0000
Message-ID: <608020.patch.c9014b4c13b8@nixpkgs.nixlore.dev>
In-Reply-To: <608020@nixpkgs.nixlore.dev>
References: <608020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608020/commits/c9014b4c13b88a3a6f79ac87c8184f92261eb022
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 .../li/libretroPackages/cores/openlara.nix    | 38 +++++++++++++++++++
 pkgs/by-name/li/libretroPackages/packages.nix |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/li/libretroPackages/cores/openlara.nix

diff --git a/pkgs/by-name/li/libretroPackages/cores/openlara.nix b/pkgs/by-name/li/libretroPackages/cores/openlara.nix
new file mode 100644
index 000000000000..b94694d2ba11
--- /dev/null
+++ b/pkgs/by-name/li/libretroPackages/cores/openlara.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  libGL,
+  libx11,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "openlara";
+  version = "0-unstable-2026-06-24";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "OpenLara";
+    rev = "e4ce52edec5a9a6ad22b69d08c687bf070e68876";
+    hash = "sha256-rCzRNUhN3kvwfWO4tYcVsKXKeVYHyo68Jc7aXBy6yb8=";
+  };
+
+  extraBuildInputs = [
+    libGL
+    libx11
+  ];
+
+  makefile = "Makefile";
+  preBuild = "cd src/platform/libretro";
+
+  meta = {
+    description = "Port of OpenLara, a classic Tomb Raider engine, to libretro";
+    homepage = "https://github.com/libretro/OpenLara";
+    license = with lib.licenses; [
+      bsd2
+      lgpl21Plus # minimp3
+    ];
+    # The OpenGL headers of the engine conflict with those of glsym on macOS
+    broken = stdenv.hostPlatform.isDarwin;
+  };
+}
diff --git a/pkgs/by-name/li/libretroPackages/packages.nix b/pkgs/by-name/li/libretroPackages/packages.nix
index 65ef8f3e8a57..e37c56d76253 100644
--- a/pkgs/by-name/li/libretroPackages/packages.nix
+++ b/pkgs/by-name/li/libretroPackages/packages.nix
@@ -146,6 +146,8 @@ lib.makeScope newScope (self: {
 
   o2em = self.callPackage ./cores/o2em.nix { };
 
+  openlara = self.callPackage ./cores/openlara.nix { };
+
   opera = self.callPackage ./cores/opera.nix { };
 
   parallel-n64 = self.callPackage ./cores/parallel-n64.nix { };
