From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] libretro.beetle-supafaust: fix build on darwin
Date: Sun, 27 Dec 2026 23:44:39 +0000
Message-ID: <608274.patch.318b44adc24f@nixpkgs.nixlore.dev>
In-Reply-To: <608274@nixpkgs.nixlore.dev>
References: <608274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608274/commits/318b44adc24f5e4c6cd50bbb688ecccf8f9e413e
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 .../by-name/li/libretroPackages/cores/beetle-supafaust.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/li/libretroPackages/cores/beetle-supafaust.nix b/pkgs/by-name/li/libretroPackages/cores/beetle-supafaust.nix
index 0e713e6f46da..43d8166782c7 100644
--- a/pkgs/by-name/li/libretroPackages/cores/beetle-supafaust.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/beetle-supafaust.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
   mkLibretroCore,
 }:
@@ -14,6 +15,12 @@ mkLibretroCore {
     hash = "sha256-malpQAapdRY/V4y2Csm36+Bo1WCRcAWnx4C4okC5S4k=";
   };
 
+  # macOS has no sem_timedwait()
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace mednafen/config.h \
+      --replace-fail "#define HAVE_SEM_TIMEDWAIT 1" ""
+  '';
+
   makefile = "Makefile";
 
   meta = {
