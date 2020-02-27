From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] luaPackages.luv: cleanup build
Date: Thu, 27 Feb 2020 11:41:17 +0000
Message-ID: <80528.rc385074484@nixpkgs.nixlore.dev>
In-Reply-To: <80528.rc384202200@nixpkgs.nixlore.dev>
References: <80528@nixpkgs.nixlore.dev> <80528.rc384202200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80528#discussion_r385074484
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
> @@ -99,6 +99,51 @@ with self; {
>  
>    luarocks-nix = callPackage ../development/tools/misc/luarocks/luarocks-nix.nix { };
>  
> +  luv = pkgs.stdenv.mkDerivation rec {

Here's my attempted patch:

```
diff --git i/CMakeLists.txt w/CMakeLists.txt
index ed0f498..0c6571f 100644
--- i/CMakeLists.txt
+++ w/CMakeLists.txt
@@ -84,6 +84,7 @@ if (LUA)
   SET(LUA_PACKAGE_CPATH "${LIBDIR}")
 
   SET(INSTALL_LIB_DIR ${LIBDIR})
+  SET(INSTALL_INC_DIR ${INCDIR})
 
   GET_FILENAME_COMPONENT(LUA_EXEC_NAME ${LUA_EXECUTABLE} NAME_WE)
   IF(LUA_EXEC_NAME STREQUAL "luajit")
diff --git i/luv-1.34.2-0.rockspec w/luv-1.34.2-0.rockspec
index 687039b..9c1d450 100644
--- i/luv-1.34.2-0.rockspec
+++ w/luv-1.34.2-0.rockspec
@@ -29,6 +29,7 @@ build = {
      LUA_INCDIR="$(LUA_INCDIR)",
      LUA="$(LUA)",
      LIBDIR="$(LIBDIR)",
+     INCDIR="$(INCDIR)",
      LUADIR="$(LUADIR)",
   },
 }
```
