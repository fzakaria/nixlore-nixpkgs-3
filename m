From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/52] libretro.dolphin: fix build on darwin
Date: Sun, 04 Oct 2026 18:43:52 +0000
Message-ID: <570239.patch.fbe2c83ed28d@nixpkgs.nixlore.dev>
In-Reply-To: <570239@nixpkgs.nixlore.dev>
References: <570239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570239/commits/fbe2c83ed28dc336874cfba8adfa9235d2a33acc
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/li/libretroPackages/cores/dolphin.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/libretroPackages/cores/dolphin.nix b/pkgs/by-name/li/libretroPackages/cores/dolphin.nix
index 4ac191cfd291..d76b76ba3ddb 100644
--- a/pkgs/by-name/li/libretroPackages/cores/dolphin.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/dolphin.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
   cmake,
   curl,
@@ -38,6 +39,8 @@ mkLibretroCore {
 
   extraBuildInputs = [
     glslang
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     libGL
     libGLU
     libevdev
