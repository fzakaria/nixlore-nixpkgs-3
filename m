From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libretro.pcsx2: enable on aarch64-linux and darwin
Date: Mon, 28 Dec 2026 10:53:57 +0000
Message-ID: <608413.patch.1ca669e2a20e@nixpkgs.nixlore.dev>
In-Reply-To: <608413@nixpkgs.nixlore.dev>
References: <608413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608413/commits/1ca669e2a20e8fb6242b8d5b6146aa4ed1177062
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/li/libretroPackages/cores/pcsx2.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/pcsx2.nix b/pkgs/by-name/li/libretroPackages/cores/pcsx2.nix
index b75259a9a6d8..494a4a3d805d 100644
--- a/pkgs/by-name/li/libretroPackages/cores/pcsx2.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/pcsx2.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   cmake,
   fetchFromGitHub,
   mkLibretroCore,
@@ -24,12 +25,16 @@ mkLibretroCore (finalAttrs: {
 
   makefile = "Makefile";
 
-  preInstall = "cd bin";
+  preInstall = "cd ${if stdenv.hostPlatform.isDarwin then "libretro" else "bin"}";
 
   meta = {
     description = "Port of PCSX2 to libretro (ParaLLEl PS2)";
     homepage = "https://github.com/libretro/parallel-ps2";
     license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.x86;
+    platforms = [
+      "aarch64-darwin"
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
   };
 })
