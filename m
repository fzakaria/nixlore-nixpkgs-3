From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/18] some cleanup
Date: Mon, 15 Jan 2018 15:53:12 +0000
Message-ID: <33903.patch.3a2e31e69c95@nixpkgs.nixlore.dev>
In-Reply-To: <33903@nixpkgs.nixlore.dev>
References: <33903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33903/commits/3a2e31e69c95e902cb067526d6a27444af989686
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/lua-5/5.1.nix        | 14 ++++++--------
 pkgs/development/interpreters/lua-5/5.2.nix        | 11 ++++-------
 pkgs/development/interpreters/lua-5/setup-hook.nix |  2 +-
 3 files changed, 11 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/interpreters/lua-5/5.1.nix b/pkgs/development/interpreters/lua-5/5.1.nix
index d6d0da866e87..20a6b4b980a9 100644
--- a/pkgs/development/interpreters/lua-5/5.1.nix
+++ b/pkgs/development/interpreters/lua-5/5.1.nix
@@ -1,9 +1,6 @@
-{ stdenv, fetchurl, fetchpatch, readline
-, hostPlatform, makeWrapper
+{ stdenv, fetchurl, readline
 , self
-# , luaPackages
-# might be ignored ?
-, lua-setup-hook, callPackage
+, callPackage
 , packageOverrides ? (self: super: {})
 }:
 
@@ -28,7 +25,7 @@ stdenv.mkDerivation rec {
   # helper functions for dealing with LUA_PATH and LUA_CPATH
   LuaPathSearchPaths    = luaPackages.getLuaPath luaversion;
   LuaCPathSearchPaths   = luaPackages.getLuaCPath luaversion;
-  setupHook = lua-setup-hook LuaPathSearchPaths LuaCPathSearchPaths;
+  setupHook = luaPackages.lua-setup-hook LuaPathSearchPaths LuaCPathSearchPaths;
 
   buildInputs = [ readline ];
 
@@ -53,8 +50,9 @@ stdenv.mkDerivation rec {
   '';
 
   passthru = rec {
-    buildEnv = callPackage ./wrapper.nix { lua=self;
-    inherit (luaPackages) requiredLuaModules;
+    buildEnv = callPackage ./wrapper.nix {
+      lua=self;
+      inherit (luaPackages) requiredLuaModules;
     };
     withPackages = import ./with-packages.nix { inherit buildEnv luaPackages;};
     pkgs = luaPackages;
diff --git a/pkgs/development/interpreters/lua-5/5.2.nix b/pkgs/development/interpreters/lua-5/5.2.nix
index 02eee5235c3f..f67f63849def 100644
--- a/pkgs/development/interpreters/lua-5/5.2.nix
+++ b/pkgs/development/interpreters/lua-5/5.2.nix
@@ -1,12 +1,9 @@
 { stdenv, fetchurl, readline
 # compiles compatibility layer with lua5.1
 , compat ? false
-, hostPlatform
-, makeWrapper
 , lua-setup-hook, callPackage
 , self
-# , getLuaPath, getLuaCPath
-, luaPackages, packageOverrides ? (self: super: {})
+, packageOverrides ? (self: super: {})
 }:
 
 let
@@ -39,9 +36,9 @@ stdenv.mkDerivation rec {
 
 
   passthru = rec {
-    # executable = "${libPrefix}m";
-    buildEnv = callPackage ./wrapper.nix { lua = self;
-    inherit (luaPackages) requiredLuaModules;
+    buildEnv = callPackage ./wrapper.nix {
+      lua = self;
+      inherit (luaPackages) requiredLuaModules;
     };
     withPackages = import ./with-packages.nix { inherit buildEnv luaPackages;};
     pkgs = luaPackages;
diff --git a/pkgs/development/interpreters/lua-5/setup-hook.nix b/pkgs/development/interpreters/lua-5/setup-hook.nix
index e1c826c30821..62caffd8d8a0 100644
--- a/pkgs/development/interpreters/lua-5/setup-hook.nix
+++ b/pkgs/development/interpreters/lua-5/setup-hook.nix
@@ -1,4 +1,4 @@
-{ runCommand, lib}:
+{ runCommand, lib, }:
 
 LuaPathSearchPaths: LuaCPathSearchPaths:
 
