From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] luaPackages.luv: cleanup build
Date: Thu, 27 Feb 2020 11:50:35 +0000
Message-ID: <80528.rc385078448@nixpkgs.nixlore.dev>
In-Reply-To: <80528.rc384202200@nixpkgs.nixlore.dev>
References: <80528@nixpkgs.nixlore.dev> <80528.rc384202200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80528#discussion_r385078448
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

But, this patch does seem to work a little bit better:

```
diff --git i/CMakeLists.txt w/CMakeLists.txt
index ed0f498..0c6571f 100644
--- i/CMakeLists.txt
+++ w/CMakeLists.txt
@@ -84,6 +84,7 @@ if (LUA)
   SET(LUA_PACKAGE_CPATH "${LIBDIR}")
 
   SET(INSTALL_LIB_DIR ${LIBDIR})
+  SET(INSTALL_INC_DIR "${LIBDIR}/../include")
 
   GET_FILENAME_COMPONENT(LUA_EXEC_NAME ${LUA_EXECUTABLE} NAME_WE)
   IF(LUA_EXEC_NAME STREQUAL "luajit")
```

Yet it fails with the same errors as before I dived into fixing the whole thing:

```
Install the project...
-- Install configuration: ""
-- Installing: /nix/store/c9pbzvmjgg5kgpwqq376wg9mbafkhsl6-luajit-2.1.0-beta3-luv-1.34.2-0/luv-1.34.2-0-rocks/luv/1.34.2-0/lib/luv.so
-- Installing: /nix/store/c9pbzvmjgg5kgpwqq376wg9mbafkhsl6-luajit-2.1.0-beta3-luv-1.34.2-0/luv-1.34.2-0-rocks/luv/1.34.2-0/lib/libluv.so.1.34.2
-- Installing: /nix/store/c9pbzvmjgg5kgpwqq376wg9mbafkhsl6-luajit-2.1.0-beta3-luv-1.34.2-0/luv-1.34.2-0-rocks/luv/1.34.2-0/lib/libluv.so.1
-- Installing: /nix/store/c9pbzvmjgg5kgpwqq376wg9mbafkhsl6-luajit-2.1.0-beta3-luv-1.34.2-0/luv-1.34.2-0-rocks/luv/1.34.2-0/lib/libluv.so
-- Installing: /nix/store/c9pbzvmjgg5kgpwqq376wg9mbafkhsl6-luajit-2.1.0-beta3-luv-1.34.2-0/luv-1.34.2-0-rocks/luv/1.34.2-0/lib/pkgconfig/libluv.pc
-- Installing: /nix/store/c9pbzvmjgg5kgpwqq376wg9mbafkhsl6-luajit-2.1.0-beta3-luv-1.34.2-0/luv-1.34.2-0-rocks/luv/1.34.2-0/lib/../include/luv.h
-- Installing: /nix/store/c9pbzvmjgg5kgpwqq376wg9mbafkhsl6-luajit-2.1.0-beta3-luv-1.34.2-0/luv-1.34.2-0-rocks/luv/1.34.2-0/lib/../include/util.h
-- Installing: /nix/store/c9pbzvmjgg5kgpwqq376wg9mbafkhsl6-luajit-2.1.0-beta3-luv-1.34.2-0/luv-1.34.2-0-rocks/luv/1.34.2-0/lib/../include/lhandle.h
-- Installing: /nix/store/c9pbzvmjgg5kgpwqq376wg9mbafkhsl6-luajit-2.1.0-beta3-luv-1.34.2-0/luv-1.34.2-0-rocks/luv/1.34.2-0/lib/../include/lreq.h
cp: cannot stat '/nix/store/c9pbzvmjgg5kgpwqq376wg9mbafkhsl6-luajit-2.1.0-beta3-luv-1.34.2-0/luv-1.34.2-0-rocks/luv/1.34.2-0/lib/libluv.so': No such file or directory

Error: Failed copying /nix/store/c9pbzvmjgg5kgpwqq376wg9mbafkhsl6-luajit-2.1.0-beta3-luv-1.34.2-0/luv-1.34.2-0-rocks/luv/1.34.2-0/lib/libluv.so to /nix/store/c9pbzvmjgg5kgpwqq376wg9mbafkhsl6-luajit-2.1.0-beta3-luv-1.34.2-0/lib/lua/5.1/libluv.so
```

I wonder now whether `luarocks make` doesn't call cmake properly - whether I should have investigate better and reported a little bit better this: https://github.com/luarocks/luarocks/issues/1155
