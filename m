From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] widelands-unwrapped: drop unused lua input
Date: Fri, 01 Jan 2027 23:57:02 +0000
Message-ID: <610364.patch.ade95c5d7e24@nixpkgs.nixlore.dev>
In-Reply-To: <610364@nixpkgs.nixlore.dev>
References: <610364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610364/commits/ade95c5d7e247da89d1425ba03b3350d5432391e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Widelands builds its bundled Eris, a Lua 5.3 fork, from
src/third_party/eris and never looks for a system Lua, so the
lua5_2_compat input is never used.

Part of https://github.com/NixOS/nixpkgs/issues/570322.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/wi/widelands-unwrapped/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/wi/widelands-unwrapped/package.nix b/pkgs/by-name/wi/widelands-unwrapped/package.nix
index 8dc0e09f3ddf..bdecf3873e87 100644
--- a/pkgs/by-name/wi/widelands-unwrapped/package.nix
+++ b/pkgs/by-name/wi/widelands-unwrapped/package.nix
@@ -17,7 +17,6 @@
   icu,
   installShellFiles,
   libpng,
-  lua5_2_compat,
   python3,
   zlib,
   minizip,
@@ -27,9 +26,6 @@
   libxext,
   libx11,
 }:
-let
-  lua = lua5_2_compat;
-in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "widelands-unwrapped";
@@ -74,7 +70,6 @@ stdenv.mkDerivation (finalAttrs: {
     glew
     icu
     libpng
-    lua
     zlib
     minizip
     asio
