From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/18] cleanup
Date: Mon, 15 Jan 2018 15:53:14 +0000
Message-ID: <33903.patch.a53b9061b05a@nixpkgs.nixlore.dev>
In-Reply-To: <33903@nixpkgs.nixlore.dev>
References: <33903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33903/commits/a53b9061b05a815a2221eb85cf1ce5c5f15a20ac
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/lua-packages.nix | 16 +++-------------
 1 file changed, 3 insertions(+), 13 deletions(-)

diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
index 07838a50d83b..513b31724742 100644
--- a/pkgs/top-level/lua-packages.nix
+++ b/pkgs/top-level/lua-packages.nix
@@ -14,7 +14,6 @@
 , fetchgit
 , overrides ? (self: super: {})
 , lib
-, libiconv
 }:
 
 let
@@ -67,16 +66,9 @@ let
     inherit toLuaModule;
     inherit lua writeText;
   });
-  # TODO move that as python/haskell does
-  # generatedPackages = lib.optionalAttrs (builtins.pathExists path) (import path {
-  #     inherit self stdenv fetchurl requiredLuaModules luaOlder luaAtLeast
-  #     isLua51 isLua52 isLuaJIT buildLuaPackage lua;
-  # });
-
 in
 with self; {
 
-  # TODO add list of derivations
   getLuaPath = majorVersion: [
      "lib/lua/${majorVersion}/?.lua" "share/lua/${majorVersion}/?.lua"
     "share/lua/${majorVersion}/?/init.lua" "lib/lua/${majorVersion}/?/init.lua"
@@ -85,10 +77,9 @@ with self; {
      "lib/lua/${majorVersion}/?.so" "share/lua/${majorVersion}/?.so" "share/lua/${majorVersion}/?/init.so"
   ];
 
-
-    inherit toLuaModule;
-    inherit requiredLuaModules luaOlder luaAtLeast
-      isLua51 isLua52 isLuaJIT buildLuarocksPackage buildLuaPackage lua callPackage;
+  inherit toLuaModule;
+  inherit requiredLuaModules luaOlder luaAtLeast
+    isLua51 isLua52 isLuaJIT buildLuarocksPackage buildLuaPackage lua callPackage;
 
   wrapLua = callPackage ../development/interpreters/lua-5/wrap-lua.nix {
     inherit lua; inherit (pkgs) makeSetupHook makeWrapper;
@@ -1132,5 +1123,4 @@ with self; {
   };
 
 });
-# TODO self ?
 in packages
