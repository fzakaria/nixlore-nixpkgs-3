From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/18] more cleanup I should revert some majorVersion changes as I did in lua_step1.
Date: Mon, 15 Jan 2018 15:53:21 +0000
Message-ID: <33903.patch.f478fa5aa010@nixpkgs.nixlore.dev>
In-Reply-To: <33903@nixpkgs.nixlore.dev>
References: <33903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33903/commits/f478fa5aa010f70d2c919ee2b0871161e7b2303a
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/lua-5/5.2.darwin.patch | 4 ++--
 pkgs/development/lua-modules/generic/default.nix     | 6 +++---
 pkgs/top-level/lua-packages.nix                      | 8 +++-----
 3 files changed, 8 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/interpreters/lua-5/5.2.darwin.patch b/pkgs/development/interpreters/lua-5/5.2.darwin.patch
index b314bd2abac3..be0e206bbfc7 100644
--- a/pkgs/development/interpreters/lua-5/5.2.darwin.patch
+++ b/pkgs/development/interpreters/lua-5/5.2.darwin.patch
@@ -15,8 +15,8 @@ index d2c7db4..dc107b3 100644
  	cd src && $(INSTALL_DATA) $(TO_INC) $(INSTALL_INC)
  	cd src && $(INSTALL_DATA) $(TO_LIB) $(INSTALL_LIB)
  	cd doc && $(INSTALL_DATA) $(TO_MAN) $(INSTALL_MAN)
-+	ln -s -f liblua.${version}.dylib $(INSTALL_LIB)/liblua.${majorVersion}.dylib
-+	ln -s -f liblua.${majorVersion}.dylib $(INSTALL_LIB)/liblua.dylib
++	ln -s -f liblua.${version}.dylib $(INSTALL_LIB)/liblua.${luaversion}.dylib
++	ln -s -f liblua.${luaversion}.dylib $(INSTALL_LIB)/liblua.dylib
  
  uninstall:
  	cd src && cd $(INSTALL_BIN) && $(RM) $(TO_BIN)
diff --git a/pkgs/development/lua-modules/generic/default.nix b/pkgs/development/lua-modules/generic/default.nix
index 5669eae96c5e..3dae32b5e15d 100644
--- a/pkgs/development/lua-modules/generic/default.nix
+++ b/pkgs/development/lua-modules/generic/default.nix
@@ -1,11 +1,11 @@
-{ lua, writeText }:
+{ lua, writeText, toLuaModule }:
 
 { buildInputs ? [], disabled ? false, ... } @ attrs:
 
 if disabled then
   throw "${attrs.name} not supported by interpreter lua-${lua.luaversion}"
 else
-  lua.stdenv.mkDerivation (
+  toLuaModule( lua.stdenv.mkDerivation (
     {
       makeFlags = [
         "PREFIX=$(out)"
@@ -51,4 +51,4 @@ else
         addEnvHooks "$hostOffset" addLuaLibCPath
       '';
     }
-  )
+  ) )
diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
index 951044bbfa4e..d6546ddde6b6 100644
--- a/pkgs/top-level/lua-packages.nix
+++ b/pkgs/top-level/lua-packages.nix
@@ -27,8 +27,6 @@ let
   isLua53 = lua.luaversion == "5.3";
   isLuaJIT = (builtins.parseDrvName lua.name).name == "luajit";
 
-  lua-setup-hook = callPackage ../development/interpreters/lua-5/setup-hook.nix { };
-
   # Check whether a derivation provides a lua module.
   hasLuaModule = drv: drv ? luaModule ;
 
@@ -56,8 +54,6 @@ let
     else if stdenv.isSunOS then "solaris"
     else throw "unsupported platform";
 
-
-  #define build lua package function
   buildLuaPackage = callPackage ../development/lua-modules/generic {
     inherit lua writeText;
   };
@@ -71,6 +67,8 @@ let
 in
 with self; {
 
+  lua-setup-hook = callPackage ../development/interpreters/lua-5/setup-hook.nix { };
+
   getLuaPath = majorVersion: [
      "lib/lua/${majorVersion}/?.lua" "share/lua/${majorVersion}/?.lua"
     "share/lua/${majorVersion}/?/init.lua" "lib/lua/${majorVersion}/?/init.lua"
@@ -79,7 +77,7 @@ with self; {
      "lib/lua/${majorVersion}/?.so" "share/lua/${majorVersion}/?.so" "share/lua/${majorVersion}/?/init.so"
   ];
 
-  inherit toLuaModule lua-setup-hook;
+  inherit toLuaModule;
   inherit requiredLuaModules luaOlder luaAtLeast
     isLua51 isLua52 isLuaJIT buildLuarocksPackage buildLuaPackage lua callPackage;
 
