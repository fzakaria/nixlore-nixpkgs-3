From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/18] cleanup
Date: Mon, 15 Jan 2018 15:53:15 +0000
Message-ID: <33903.patch.8487b4caea4d@nixpkgs.nixlore.dev>
In-Reply-To: <33903@nixpkgs.nixlore.dev>
References: <33903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33903/commits/8487b4caea4da1015ea8b250aa0d93c076b0c769
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/lua-5/5.1.nix |  1 -
 pkgs/development/interpreters/lua-5/5.2.nix |  2 --
 pkgs/development/interpreters/lua-5/5.3.nix | 20 ++++++++++++--------
 pkgs/top-level/all-packages.nix             |  7 -------
 4 files changed, 12 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/interpreters/lua-5/5.1.nix b/pkgs/development/interpreters/lua-5/5.1.nix
index 20a6b4b980a9..4a5334a73616 100644
--- a/pkgs/development/interpreters/lua-5/5.1.nix
+++ b/pkgs/development/interpreters/lua-5/5.1.nix
@@ -22,7 +22,6 @@ stdenv.mkDerivation rec {
     sha256 = "2640fc56a795f29d28ef15e13c34a47e223960b0240e8cb0a82d9b0738695333";
   };
 
-  # helper functions for dealing with LUA_PATH and LUA_CPATH
   LuaPathSearchPaths    = luaPackages.getLuaPath luaversion;
   LuaCPathSearchPaths   = luaPackages.getLuaCPath luaversion;
   setupHook = luaPackages.lua-setup-hook LuaPathSearchPaths LuaCPathSearchPaths;
diff --git a/pkgs/development/interpreters/lua-5/5.2.nix b/pkgs/development/interpreters/lua-5/5.2.nix
index f67f63849def..222cf788dc30 100644
--- a/pkgs/development/interpreters/lua-5/5.2.nix
+++ b/pkgs/development/interpreters/lua-5/5.2.nix
@@ -19,10 +19,8 @@ stdenv.mkDerivation rec {
   luaversion = "5.2";
   version = "${luaversion}.4";
 
-  # helper functions for dealing with LUA_PATH and LUA_CPATH
   LuaPathSearchPaths    = luaPackages.getLuaPath luaversion;
   LuaCPathSearchPaths   = luaPackages.getLuaCPath luaversion;
-
   setupHook = lua-setup-hook LuaPathSearchPaths LuaCPathSearchPaths;
 
   src = fetchurl {
diff --git a/pkgs/development/interpreters/lua-5/5.3.nix b/pkgs/development/interpreters/lua-5/5.3.nix
index 82a213bad882..84d84cd08086 100644
--- a/pkgs/development/interpreters/lua-5/5.3.nix
+++ b/pkgs/development/interpreters/lua-5/5.3.nix
@@ -1,9 +1,11 @@
 { stdenv, fetchurl, readline, compat ? false
 , lua-setup-hook, callPackage
 , self
-, luaPackages, packageOverrides ? (self: super: {})
+, packageOverrides ? (self: super: {})
 }:
-
+let
+    luaPackages = callPackage ../../lua-modules {lua=self; overrides=packageOverrides;};
+in
 stdenv.mkDerivation rec {
   name = "lua-${version}";
   luaversion = "5.3";
@@ -14,6 +16,10 @@ stdenv.mkDerivation rec {
     sha256 = "0c2eed3f960446e1a3e4b9a1ca2f3ff893b6ce41942cf54d5dd59ab4b3b058ac";
   };
 
+  LuaPathSearchPaths    = luaPackages.getLuaPath luaversion;
+  LuaCPathSearchPaths   = luaPackages.getLuaCPath luaversion;
+  setupHook = luaPackages.lua-setup-hook LuaPathSearchPaths LuaCPathSearchPaths;
+
   buildInputs = [ readline ];
 
   patches = if stdenv.isDarwin then [ ./5.2.darwin.patch ] else [];
@@ -58,12 +64,10 @@ stdenv.mkDerivation rec {
     ln -s "$out/lib/pkgconfig/lua.pc" "$out/lib/pkgconfig/lua${luaversion}.pc"
   '';
 
-  passthru = let
-    luaPackages = callPackage ../../../top-level/lua-packages.nix {lua=self; overrides=packageOverrides;};
-  in rec {
-    # executable = "${libPrefix}m";
-    buildEnv = callPackage ./wrapper.nix { lua = self;
-    inherit (luaPackages) requiredLuaModules;
+  passthru = rec {
+    buildEnv = callPackage ./wrapper.nix {
+      lua = self;
+      inherit (luaPackages) requiredLuaModules;
     };
     withPackages = import ./with-packages.nix { inherit buildEnv luaPackages;};
     pkgs = luaPackages;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 86c61e5fba8e..aabba90cc234 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7825,29 +7825,22 @@ in
   ### LUA MODULES
   lua-setup-hook = callPackage ../development/interpreters/lua-5/setup-hook.nix { };
 
-  # don't add ./?.lua or if you do it change the checks
-  # else every folder is going to be added and generate
-  # "/bin/tar: Argument list too long'
   lua5_1 = callPackage ../development/interpreters/lua-5/5.1.nix {
     self = lua5_1;
   };
   lua5_2 = callPackage ../development/interpreters/lua-5/5.2.nix {
     self = lua5_2;
-    # inherit getLuaPath getLuaCPath;
   };
   lua5_2_compat = callPackage ../development/interpreters/lua-5/5.2.nix {
     compat = true;
     self = lua5_2;
-    # inherit getLuaPath getLuaCPath;
   };
   lua5_3 = callPackage ../development/interpreters/lua-5/5.3.nix {
     self = lua5_3;
-    # inherit getLuaPath getLuaCPath;
   };
   lua5_3_compat = callPackage ../development/interpreters/lua-5/5.3.nix {
     compat = true;
     self = lua5_3;
-    # inherit getLuaPath getLuaCPath;
   };
   lua5 = lua5_2_compat;
   lua = lua5;
