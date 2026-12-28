From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] libretro.play: fix build on darwin
Date: Mon, 28 Dec 2026 02:53:00 +0000
Message-ID: <608313.patch.f6b91de4a6d4@nixpkgs.nixlore.dev>
In-Reply-To: <608313@nixpkgs.nixlore.dev>
References: <608313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608313/commits/f6b91de4a6d48716e4e190790fbdfb2523594752
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/li/libretroPackages/cores/play.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/li/libretroPackages/cores/play.nix b/pkgs/by-name/li/libretroPackages/cores/play.nix
index 52a160a8bbde..87922dd2286d 100644
--- a/pkgs/by-name/li/libretroPackages/cores/play.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/play.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   boost,
   bzip2,
   cmake,
@@ -39,6 +40,10 @@ mkLibretroCore {
   cmakeFlags = [
     "-DBUILD_PLAY=OFF"
     "-DBUILD_LIBRETRO_CORE=ON"
+    "-DBUILD_TESTS=OFF"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    "-DCMAKE_OSX_DEPLOYMENT_TARGET=${stdenv.hostPlatform.darwinMinVersion}"
   ];
   postBuild = "cd Source/ui_libretro";
   # FIXME: workaround the following GCC 13 error:
