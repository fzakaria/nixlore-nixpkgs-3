From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/18] moved lua-setup-hook
Date: Mon, 15 Jan 2018 15:53:19 +0000
Message-ID: <33903.patch.72a8a475ea43@nixpkgs.nixlore.dev>
In-Reply-To: <33903@nixpkgs.nixlore.dev>
References: <33903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33903/commits/72a8a475ea433570e05994f566b226dc18a16e96
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/lua-5/5.2.nix | 4 ++--
 pkgs/development/interpreters/lua-5/5.3.nix | 2 +-
 pkgs/top-level/all-packages.nix             | 1 -
 pkgs/top-level/lua-packages.nix             | 4 +++-
 4 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/interpreters/lua-5/5.2.nix b/pkgs/development/interpreters/lua-5/5.2.nix
index 222cf788dc30..afe927edc876 100644
--- a/pkgs/development/interpreters/lua-5/5.2.nix
+++ b/pkgs/development/interpreters/lua-5/5.2.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchurl, readline
 # compiles compatibility layer with lua5.1
 , compat ? false
-, lua-setup-hook, callPackage
+, callPackage
 , self
 , packageOverrides ? (self: super: {})
 }:
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
 
   LuaPathSearchPaths    = luaPackages.getLuaPath luaversion;
   LuaCPathSearchPaths   = luaPackages.getLuaCPath luaversion;
-  setupHook = lua-setup-hook LuaPathSearchPaths LuaCPathSearchPaths;
+  setupHook = luaPackages.lua-setup-hook LuaPathSearchPaths LuaCPathSearchPaths;
 
   src = fetchurl {
     url = "https://www.lua.org/ftp/${name}.tar.gz";
diff --git a/pkgs/development/interpreters/lua-5/5.3.nix b/pkgs/development/interpreters/lua-5/5.3.nix
index 3925979e4cd7..2fca8bb4fe72 100644
--- a/pkgs/development/interpreters/lua-5/5.3.nix
+++ b/pkgs/development/interpreters/lua-5/5.3.nix
@@ -4,7 +4,7 @@
 , packageOverrides ? (self: super: {})
 }:
 let
-    luaPackages = callPackage ../../lua-modules {lua=self; overrides=packageOverrides;};
+  luaPackages = callPackage ../../lua-modules {lua=self; overrides=packageOverrides;};
 in
 stdenv.mkDerivation rec {
   name = "lua-${version}";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d66115b8dbda..1ac787337452 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7823,7 +7823,6 @@ in
   wabt = callPackage ../development/tools/wabt { };
 
   ### LUA MODULES
-  lua-setup-hook = callPackage ../development/interpreters/lua-5/setup-hook.nix { };
 
   lua5_1 = callPackage ../development/interpreters/lua-5/5.1.nix {
     self = lua5_1;
diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
index 513b31724742..951044bbfa4e 100644
--- a/pkgs/top-level/lua-packages.nix
+++ b/pkgs/top-level/lua-packages.nix
@@ -27,6 +27,8 @@ let
   isLua53 = lua.luaversion == "5.3";
   isLuaJIT = (builtins.parseDrvName lua.name).name == "luajit";
 
+  lua-setup-hook = callPackage ../development/interpreters/lua-5/setup-hook.nix { };
+
   # Check whether a derivation provides a lua module.
   hasLuaModule = drv: drv ? luaModule ;
 
@@ -77,7 +79,7 @@ with self; {
      "lib/lua/${majorVersion}/?.so" "share/lua/${majorVersion}/?.so" "share/lua/${majorVersion}/?/init.so"
   ];
 
-  inherit toLuaModule;
+  inherit toLuaModule lua-setup-hook;
   inherit requiredLuaModules luaOlder luaAtLeast
     isLua51 isLua52 isLuaJIT buildLuarocksPackage buildLuaPackage lua callPackage;
 
