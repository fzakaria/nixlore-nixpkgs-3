From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] swiften: drop unused lua input
Date: Mon, 21 Dec 2026 21:33:54 +0000
Message-ID: <605724.patch.e54f8146be8e@nixpkgs.nixlore.dev>
In-Reply-To: <605724@nixpkgs.nixlore.dev>
References: <605724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605724/commits/e54f8146be8e32078f66f6fcc5292dca7ea9fd81
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only Sluift, the Lua bindings, uses Lua. With Lua available, SCons
built Sluift, but the install target only installs Swiften, so it was
discarded. Without Lua, SCons skips Sluift.

Part of https://github.com/NixOS/nixpkgs/issues/570322.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/sw/swiften/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/sw/swiften/package.nix b/pkgs/by-name/sw/swiften/package.nix
index 164fe834b2fb..2fd390f69a3b 100644
--- a/pkgs/by-name/sw/swiften/package.nix
+++ b/pkgs/by-name/sw/swiften/package.nix
@@ -2,7 +2,6 @@
   stdenv,
   lib,
   libidn,
-  lua5_2_compat,
   miniupnpc,
   expat,
   zlib,
@@ -14,9 +13,6 @@
   boost186,
   scons,
 }:
-let
-  lua = lua5_2_compat;
-in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "swiften";
@@ -49,7 +45,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libidn
-    lua
     miniupnpc
     expat
     zlib
