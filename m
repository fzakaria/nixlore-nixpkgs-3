From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] libretro.citra: fix build on darwin
Date: Mon, 28 Dec 2026 02:52:55 +0000
Message-ID: <608313.patch.04bc725e712f@nixpkgs.nixlore.dev>
In-Reply-To: <608313@nixpkgs.nixlore.dev>
References: <608313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608313/commits/04bc725e712f2023a36c0fe6c40534a1ed0d98c7
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/li/libretroPackages/cores/citra.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/citra.nix b/pkgs/by-name/li/libretroPackages/cores/citra.nix
index 76d645047233..aa0e81d8b76b 100644
--- a/pkgs/by-name/li/libretroPackages/cores/citra.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/citra.nix
@@ -1,11 +1,14 @@
 {
   lib,
+  stdenv,
   cmake,
+  darwin,
   fetchFromGitHub,
   libGL,
   libGLU,
   libx11,
   mkLibretroCore,
+  moltenvk,
 }:
 mkLibretroCore {
   core = "citra";
@@ -25,9 +28,13 @@ mkLibretroCore {
     libGL
     libGLU
     libx11
-  ];
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ moltenvk ];
 
-  extraNativeBuildInputs = [ cmake ];
+  extraNativeBuildInputs = [
+    cmake
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.bootstrap_cmds ];
 
   # https://github.com/libretro/citra/blob/a0483e9abe8134ae6b290cdca7d49cb77689f05b/.gitlab-ci.yml#L6
   cmakeFlags = with lib.strings; [
@@ -41,6 +48,7 @@ mkLibretroCore {
     (cmakeBool "ENABLE_LIBUSB" false)
     (cmakeBool "CITRA_ENABLE_BUNDLE_TARGET" false)
     (cmakeBool "CITRA_WARNINGS_AS_ERRORS" false)
+    (cmakeBool "USE_SYSTEM_MOLTENVK" true)
     # glslang's SPIR-V optimizer needs SPIRV-Tools, which is not vendored
     (cmakeBool "ENABLE_OPT" false)
     # Workaround the following error:
