From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libretro.{atari800,beetle-pce-fast,fuse,vice-*,yabause}: fix build on darwin
Date: Sun, 27 Dec 2026 22:33:16 +0000
Message-ID: <608251.patch.4a9c5ee8b892@nixpkgs.nixlore.dev>
In-Reply-To: <608251@nixpkgs.nixlore.dev>
References: <608251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608251/commits/4a9c5ee8b892accf95a30c85b9293fc8287417ee
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/li/libretroPackages/cores/atari800.nix        | 3 +++
 pkgs/by-name/li/libretroPackages/cores/beetle-pce-fast.nix | 3 +++
 pkgs/by-name/li/libretroPackages/cores/fuse.nix            | 3 +++
 pkgs/by-name/li/libretroPackages/cores/vice.nix            | 2 ++
 pkgs/by-name/li/libretroPackages/cores/yabause.nix         | 3 +++
 5 files changed, 14 insertions(+)

diff --git a/pkgs/by-name/li/libretroPackages/cores/atari800.nix b/pkgs/by-name/li/libretroPackages/cores/atari800.nix
index 46bf4593b4a6..ac84cc934b68 100644
--- a/pkgs/by-name/li/libretroPackages/cores/atari800.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/atari800.nix
@@ -17,6 +17,9 @@ mkLibretroCore rec {
   makefile = "Makefile";
   makeFlags = [ "GIT_VERSION=${builtins.substring 0 7 src.rev}" ];
 
+  # The bundled zlib defines fdopen to NULL on darwin
+  env.NIX_CFLAGS_COMPILE = "-Dfdopen=fdopen";
+
   meta = {
     description = "Port of Atari800 to libretro";
     homepage = "https://github.com/libretro/libretro-atari800";
diff --git a/pkgs/by-name/li/libretroPackages/cores/beetle-pce-fast.nix b/pkgs/by-name/li/libretroPackages/cores/beetle-pce-fast.nix
index e0b5ff00d89b..14b20f3bbd4e 100644
--- a/pkgs/by-name/li/libretroPackages/cores/beetle-pce-fast.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/beetle-pce-fast.nix
@@ -16,6 +16,9 @@ mkLibretroCore {
 
   makefile = "Makefile";
 
+  # The bundled zlib defines fdopen to NULL on darwin
+  env.NIX_CFLAGS_COMPILE = "-Dfdopen=fdopen";
+
   meta = {
     description = "Port of Mednafen's PC Engine fast core to libretro";
     homepage = "https://github.com/libretro/beetle-pce-fast-libretro";
diff --git a/pkgs/by-name/li/libretroPackages/cores/fuse.nix b/pkgs/by-name/li/libretroPackages/cores/fuse.nix
index 442c41219543..fec4fff6de2c 100644
--- a/pkgs/by-name/li/libretroPackages/cores/fuse.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/fuse.nix
@@ -14,6 +14,9 @@ mkLibretroCore {
     hash = "sha256-9MjPwYuAbpiItLe21RUqA+mjOaTC/SmhBNyEBcoLdiY=";
   };
 
+  # The bundled zlib defines fdopen to NULL on darwin
+  env.NIX_CFLAGS_COMPILE = "-Dfdopen=fdopen";
+
   meta = {
     description = "Port of the Fuse Unix Spectrum Emulator to libretro";
     homepage = "https://github.com/libretro/fuse-libretro";
diff --git a/pkgs/by-name/li/libretroPackages/cores/vice.nix b/pkgs/by-name/li/libretroPackages/cores/vice.nix
index 385be298f0be..5f75b80cf436 100644
--- a/pkgs/by-name/li/libretroPackages/cores/vice.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/vice.nix
@@ -19,6 +19,8 @@ mkLibretroCore {
 
   env = {
     EMUTYPE = "${type}";
+    # The bundled zlib defines fdopen to NULL on darwin
+    NIX_CFLAGS_COMPILE = "-Dfdopen=fdopen";
   };
 
   meta = {
diff --git a/pkgs/by-name/li/libretroPackages/cores/yabause.nix b/pkgs/by-name/li/libretroPackages/cores/yabause.nix
index 5bf486c38ec0..b56a2bb3a27f 100644
--- a/pkgs/by-name/li/libretroPackages/cores/yabause.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/yabause.nix
@@ -20,6 +20,9 @@ mkLibretroCore {
   makeFlags = lib.optional (!stdenv.hostPlatform.isx86) "HAVE_SSE=0";
   preBuild = "cd yabause/src/libretro";
 
+  # The bundled zlib defines fdopen to NULL on darwin
+  env.NIX_CFLAGS_COMPILE = "-Dfdopen=fdopen";
+
   meta = {
     description = "Port of Yabause to libretro";
     homepage = "https://github.com/libretro/yabause";
