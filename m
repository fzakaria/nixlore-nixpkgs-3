From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.parallel-dc: init at 0-unstable-2026-12-29
Date: Wed, 30 Dec 2026 04:04:19 +0000
Message-ID: <609267.patch.d3b4273bdffb@nixpkgs.nixlore.dev>
In-Reply-To: <609267@nixpkgs.nixlore.dev>
References: <609267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609267/commits/d3b4273bdffb1efa3d62c4deec7332ccdb3b2f9d
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 .../li/libretroPackages/cores/parallel-dc.nix | 37 +++++++++++++++++++
 pkgs/by-name/li/libretroPackages/packages.nix |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/li/libretroPackages/cores/parallel-dc.nix

diff --git a/pkgs/by-name/li/libretroPackages/cores/parallel-dc.nix b/pkgs/by-name/li/libretroPackages/cores/parallel-dc.nix
new file mode 100644
index 000000000000..1c18f52e4e66
--- /dev/null
+++ b/pkgs/by-name/li/libretroPackages/cores/parallel-dc.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  libGL,
+  mkLibretroCore,
+}:
+mkLibretroCore (finalAttrs: {
+  core = "parallel-dc";
+  version = "0-unstable-2026-12-29";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "parallel-dc";
+    rev = "5695678b0cff81e62d272eee8d9e8c36645c08e1";
+    hash = "sha256-uK7dl0FHUS3dccIua6IfNql2eGPA76WqSd0g1DJR7tM=";
+  };
+
+  extraBuildInputs = [ libGL ];
+
+  makefile = "Makefile";
+  makeFlags = [
+    # Upstream appends this to "0.1"
+    "GIT_VERSION=-${builtins.substring 0 7 finalAttrs.src.rev}"
+  ]
+  # Upstream builds for Intel on darwin unless told otherwise
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ "arch=arm" ];
+
+  meta = {
+    description = "Port of Flycast to libretro (ParaLLEl DC)";
+    homepage = "https://github.com/libretro/parallel-dc";
+    license = with lib.licenses; [
+      gpl2Plus
+      gpl3Only # xBRZ
+    ];
+  };
+})
diff --git a/pkgs/by-name/li/libretroPackages/packages.nix b/pkgs/by-name/li/libretroPackages/packages.nix
index 90d9b0a125b9..95a7937d258f 100644
--- a/pkgs/by-name/li/libretroPackages/packages.nix
+++ b/pkgs/by-name/li/libretroPackages/packages.nix
@@ -168,6 +168,8 @@ lib.makeScope newScope (self: {
 
   panda3ds = self.callPackage ./cores/panda3ds.nix { };
 
+  parallel-dc = self.callPackage ./cores/parallel-dc.nix { };
+
   parallel-n64 = self.callPackage ./cores/parallel-n64.nix { };
 
   pd777 = self.callPackage ./cores/pd777.nix { };
