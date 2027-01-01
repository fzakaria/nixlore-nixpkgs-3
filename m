From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.vitaquake3: init at 0-unstable-2026-12-31
Date: Fri, 01 Jan 2027 14:44:28 +0000
Message-ID: <610175.patch.b22f39a67593@nixpkgs.nixlore.dev>
In-Reply-To: <610175@nixpkgs.nixlore.dev>
References: <610175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610175/commits/b22f39a6759308183b0e8314327b4fe16690a85a
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 .../li/libretroPackages/cores/vitaquake3.nix  | 28 +++++++++++++++++++
 pkgs/by-name/li/libretroPackages/packages.nix |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/li/libretroPackages/cores/vitaquake3.nix

diff --git a/pkgs/by-name/li/libretroPackages/cores/vitaquake3.nix b/pkgs/by-name/li/libretroPackages/cores/vitaquake3.nix
new file mode 100644
index 000000000000..d8b10730072a
--- /dev/null
+++ b/pkgs/by-name/li/libretroPackages/cores/vitaquake3.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  libGL,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "vitaquake3";
+  version = "0-unstable-2026-12-31";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "vitaquake3";
+    rev = "f38d28eeae6c6435b4e3c8e539449d42976ce315";
+    hash = "sha256-JoGmaVh4zvqaCWeli4UVy7rGJE5+WwoMkAfR3ImASQM=";
+  };
+
+  extraBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ libGL ];
+
+  makefile = "Makefile";
+
+  meta = {
+    description = "Port of vitaQuakeIII to libretro";
+    homepage = "https://github.com/libretro/vitaquake3";
+    license = lib.licenses.gpl3Plus;
+  };
+}
diff --git a/pkgs/by-name/li/libretroPackages/packages.nix b/pkgs/by-name/li/libretroPackages/packages.nix
index 5ce86bb90d70..b876e29aa535 100644
--- a/pkgs/by-name/li/libretroPackages/packages.nix
+++ b/pkgs/by-name/li/libretroPackages/packages.nix
@@ -293,6 +293,8 @@ lib.makeScope newScope (self: {
 
   vita3k = self.callPackage ./cores/vita3k.nix { };
 
+  vitaquake3 = self.callPackage ./cores/vitaquake3.nix { };
+
   x1 = self.callPackage ./cores/x1.nix { };
 
   yabause = self.callPackage ./cores/yabause.nix { };
