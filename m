From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azahar: use boost192 to fix crashes on darwin
Date: Tue, 29 Dec 2026 12:24:31 +0000
Message-ID: <608910.patch.4d1e272541fd@nixpkgs.nixlore.dev>
In-Reply-To: <608910@nixpkgs.nixlore.dev>
References: <608910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608910/commits/4d1e272541fde633bdaf1611d10cbcd635275a1f
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/az/azahar/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/az/azahar/package.nix b/pkgs/by-name/az/azahar/package.nix
index 7d0838eada43..84c72c8d5c1f 100644
--- a/pkgs/by-name/az/azahar/package.nix
+++ b/pkgs/by-name/az/azahar/package.nix
@@ -1,5 +1,5 @@
 {
-  boost,
+  boost192,
   catch2_3,
   cmake,
   cryptopp,
@@ -59,6 +59,11 @@ let
     cmakeBool
     getLib
     ;
+
+  # Games crash on darwin without the ICL/libc++ 22 fix.
+  # Drop when the default Boost is 1.92+
+  # https://github.com/boostorg/icl/pull/54
+  boost = boost192;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "azahar";
@@ -94,7 +99,7 @@ stdenv.mkDerivation (finalAttrs: {
     catch2_3
     cryptopp
     cpp-jwt
-    dynarmic
+    (dynarmic.override { inherit boost; })
     enet
     fmt
     ffmpeg_7-headless
