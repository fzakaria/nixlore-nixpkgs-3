From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libretro.stella: fix build on darwin
Date: Sun, 27 Dec 2026 22:33:18 +0000
Message-ID: <608251.patch.67d49bfc5af8@nixpkgs.nixlore.dev>
In-Reply-To: <608251@nixpkgs.nixlore.dev>
References: <608251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608251/commits/67d49bfc5af86902ac7bfbe84d61da3c29243c87
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/li/libretroPackages/cores/stella.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/li/libretroPackages/cores/stella.nix b/pkgs/by-name/li/libretroPackages/cores/stella.nix
index 720dd33d318b..ed5f89f5a99c 100644
--- a/pkgs/by-name/li/libretroPackages/cores/stella.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/stella.nix
@@ -1,5 +1,7 @@
 {
   lib,
+  stdenv,
+  darwinMinVersionHook,
   fetchFromGitHub,
   mkLibretroCore,
 }:
@@ -14,6 +16,17 @@ mkLibretroCore {
     hash = "sha256-CgWC+rcOLcgqJ1ru0PkYoawyf+8/sJfmTEqSrRAWbSE=";
   };
 
+  # Use the target of nixpkgs
+  postPatch = ''
+    substituteInPlace src/os/libretro/Makefile \
+      --replace-fail '-target x86_64-apple-macos10.13' ""
+  '';
+
+  extraBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    # Floating-point std::from_chars
+    (darwinMinVersionHook "26.0")
+  ];
+
   makefile = "Makefile";
   preBuild = "cd src/os/libretro";
   dontConfigure = true;
