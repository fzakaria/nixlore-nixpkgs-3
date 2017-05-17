From: "Kjetil Orbekk" <kjetil.orbekk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lua packages: propagate libs with a setupHook
Date: Wed, 17 May 2017 03:04:55 +0000
Message-ID: <25846.patch.7e4a06c17db1@nixpkgs.nixlore.dev>
In-Reply-To: <25846@nixpkgs.nixlore.dev>
References: <25846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25846/commits/7e4a06c17db1b479e69d2a4f90eede19b1d858cd
X-GitHub-Login: orbekk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The LUA_PATH and LUA_CPATH variables are needed to load libraries.
This setupHook exports them to the environment.

This allows using installed libraries directly, e.g.,

nix-instantiate --eval --expr 'with import <nixpkgs> {}; with luaPackages; getLuaCPath cjson'

Also fixes some indentation in the lua-modules/generic/default.nix
file as it was inconsistent.
---
 .../lua-modules/generic/default.nix           | 45 ++++++++++++-------
 pkgs/top-level/lua-packages.nix               |  6 ++-
 2 files changed, 33 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/lua-modules/generic/default.nix b/pkgs/development/lua-modules/generic/default.nix
index 2a44cdfca0b0..b9423bc9564a 100644
--- a/pkgs/development/lua-modules/generic/default.nix
+++ b/pkgs/development/lua-modules/generic/default.nix
@@ -1,4 +1,4 @@
-lua:
+{ lua, writeText }:
 
 { buildInputs ? [], disabled ? false, ... } @ attrs:
 
@@ -6,19 +6,32 @@ if disabled then
   throw "${attrs.name} not supported by interpreter lua-${lua.luaversion}"
 else
   lua.stdenv.mkDerivation ({
+    preBuild = ''
+      makeFlagsArray=(
+        PREFIX=$out
+        LUA_LIBDIR="$out/lib/lua/${lua.luaversion}"
+        LUA_INC="-I${lua}/include");
+    '';
+  } //
+  attrs // {
+    name = "lua${lua.luaversion}-" + attrs.name;
+    buildInputs = buildInputs ++ [ lua ];
 
-      preBuild = ''
-        makeFlagsArray=(
-          PREFIX=$out
-          LUA_LIBDIR="$out/lib/lua/${lua.luaversion}"
-          LUA_INC="-I${lua}/include");
-      '';
-    }
-    //
-    attrs
-    //
-    {
-      name = "lua${lua.luaversion}-" + attrs.name;
-      buildInputs = buildInputs ++ [ lua ];
-    }
-  )
+    # The function addToSearchPathWithCustomDelimiter breaks with ";" in
+    # the search path.
+    setupHook = writeText "setup-hook.sh" ''
+      addLuaPath() {
+        if [[ -d "$1/lib/lua/${lua.luaversion}" ]]; then
+          LUA_PATH="$1/lib/lua/${lua.luaversion}/?.lua;$LUA_PATH"
+          LUA_CPATH="$1/lib/lua/${lua.luaversion}/?.so;$LUA_CPATH"
+        fi
+        if [[ -d "$1/share/lua/${lua.luaversion}" ]]; then
+          LUA_PATH="$1/share/lua/${lua.luaversion}/?.lua;$LUA_PATH"
+          LUA_CPATH="$1/share/lua/${lua.luaversion}/?.so;$LUA_CPATH"
+        fi
+        export LUA_PATH
+        export LUA_CPATH
+      }
+      envHooks+=(addLuaPath)
+    '';
+  })
diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
index 71aef7544dd1..0575323082ce 100644
--- a/pkgs/top-level/lua-packages.nix
+++ b/pkgs/top-level/lua-packages.nix
@@ -8,7 +8,7 @@
 { fetchurl, fetchzip, stdenv, lua, callPackage, unzip, zziplib, pkgconfig, libtool
 , pcre, oniguruma, gnulib, tre, glibc, sqlite, openssl, expat, cairo
 , perl, gtk2, python, glib, gobjectIntrospection, libevent, zlib, autoreconfHook
-, fetchFromGitHub, libmpack
+, fetchFromGitHub, libmpack, writeText
 }:
 
 let
@@ -33,7 +33,9 @@ let
   getLuaCPath   = lib : getPath lib "so";
 
   #define build lua package function
-  buildLuaPackage = callPackage ../development/lua-modules/generic lua;
+  buildLuaPackage = callPackage ../development/lua-modules/generic {
+    inherit lua writeText;
+  };
 
   luarocks = callPackage ../development/tools/misc/luarocks {
     inherit lua;
