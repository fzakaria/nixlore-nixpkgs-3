From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.tyrquake: init at 0-unstable-2027-01-01
Date: Fri, 01 Jan 2027 15:05:23 +0000
Message-ID: <610184.patch.ebcd3e8b29a8@nixpkgs.nixlore.dev>
In-Reply-To: <610184@nixpkgs.nixlore.dev>
References: <610184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610184/commits/ebcd3e8b29a8a5af3b86f9f13ab8c52aafcc65d0
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 .../li/libretroPackages/cores/tyrquake.nix    | 31 +++++++++++++++++++
 pkgs/by-name/li/libretroPackages/packages.nix |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/li/libretroPackages/cores/tyrquake.nix

diff --git a/pkgs/by-name/li/libretroPackages/cores/tyrquake.nix b/pkgs/by-name/li/libretroPackages/cores/tyrquake.nix
new file mode 100644
index 000000000000..d0be156d6f79
--- /dev/null
+++ b/pkgs/by-name/li/libretroPackages/cores/tyrquake.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "tyrquake";
+  version = "0-unstable-2027-01-01";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "tyrquake";
+    rev = "672a6a81e340756276a77a0e5a8ff61c3ad59c27";
+    hash = "sha256-6in1BaBBOHXBeEcFY8Lab9CuwDGLeYdEZd7ag+yeK4Q=";
+  };
+
+  # Fix the black screen with the "gl" video driver of RetroArch, which leaves its shader in use
+  postPatch = ''
+    substituteInPlace common/hw_gl.c \
+      --replace-fail "gl.Viewport(0, 0, gl_w, gl_h);" \
+        "if (gl_mode != GLM_GLSL && gl.UseProgram) gl.UseProgram(0); gl.Viewport(0, 0, gl_w, gl_h);"
+  '';
+
+  makefile = "Makefile";
+
+  meta = {
+    description = "Port of TyrQuake to libretro";
+    homepage = "https://github.com/libretro/tyrquake";
+    license = lib.licenses.gpl2Plus;
+  };
+}
diff --git a/pkgs/by-name/li/libretroPackages/packages.nix b/pkgs/by-name/li/libretroPackages/packages.nix
index 5ce86bb90d70..1e5840b22f23 100644
--- a/pkgs/by-name/li/libretroPackages/packages.nix
+++ b/pkgs/by-name/li/libretroPackages/packages.nix
@@ -259,6 +259,8 @@ lib.makeScope newScope (self: {
 
   twenty-fortyeight = self.callPackage ./cores/twenty-fortyeight.nix { };
 
+  tyrquake = self.callPackage ./cores/tyrquake.nix { };
+
   uzdoom = self.callPackage ./cores/uzdoom.nix { };
 
   uzem = self.callPackage ./cores/uzem.nix { };
