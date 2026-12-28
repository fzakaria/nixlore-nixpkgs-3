From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.mame: fix build on darwin
Date: Mon, 28 Dec 2026 13:35:15 +0000
Message-ID: <608490.patch.2d9510510060@nixpkgs.nixlore.dev>
In-Reply-To: <608490@nixpkgs.nixlore.dev>
References: <608490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608490/commits/2d95105100609e46bf11be3d8bcef676f89e7abb
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 .../li/libretroPackages/cores/mame.nix        | 22 +++++++++++++++++--
 1 file changed, 20 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/mame.nix b/pkgs/by-name/li/libretroPackages/cores/mame.nix
index 7f2c7db752e0..e7d6e4e5181f 100644
--- a/pkgs/by-name/li/libretroPackages/cores/mame.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/mame.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
   mkLibretroCore,
   python3,
@@ -19,14 +20,31 @@ mkLibretroCore {
     fetchSubmodules = true;
   };
 
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # Use the compiler and the deployment target of nixpkgs
+    sed -i 3rdparty/genie/build/gmake.darwin/genie.make \
+      -e 's/gcc$/cc/; s/g++$/c++/; s/ -mmacosx-version-min=[0-9.]*//'
+  '';
+
   extraNativeBuildInputs = [ python3 ];
-  extraBuildInputs = [
+  extraBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     alsa-lib
     libGLU
     libGL
   ];
   # Setting this is breaking compilation of src/3rdparty/genie for some reason
-  makeFlags = [ "ARCH=" ];
+  makeFlags = [
+    "ARCH="
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # Unset, the overrides below are ignored otherwise
+    "CROSS_BUILD="
+    "OVERRIDE_CC=clang"
+    "OVERRIDE_CXX=clang++"
+    # Build for arm64 instead of x86_64, without the paths of Xcode
+    "CROSS_COMPILE=1"
+    "ARCHOPTS="
+  ];
 
   meta = {
     description = "Port of MAME to libretro";
