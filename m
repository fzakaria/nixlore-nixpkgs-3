From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libretro.dolphin: fix build on darwin
Date: Mon, 28 Dec 2026 04:10:16 +0000
Message-ID: <608344.patch.149925dd825d@nixpkgs.nixlore.dev>
In-Reply-To: <608344@nixpkgs.nixlore.dev>
References: <608344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608344/commits/149925dd825d884fa55168e486624804eae47ba8
X-GitHub-Login: iedame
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
