From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] luaPackages.luv: cleanup build
Date: Thu, 27 Feb 2020 09:44:45 +0000
Message-ID: <80528.rc385013836@nixpkgs.nixlore.dev>
In-Reply-To: <80528.rc384202200@nixpkgs.nixlore.dev>
References: <80528@nixpkgs.nixlore.dev> <80528.rc384202200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80528#discussion_r385013836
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

OK now that they've accepted our request and 1.34.2-0 got out, I tried updating once more luv and I got the tree I was hoping to get. Yet `nvim-client` still fails to build. Although `lua -e 'require("luv")'` doesn't fail as it's found in `LUA_CPATH`.

I tried using `buildLuaPackage` instead of `stdenv.mkDerivation` and it didn't help - I got the error:
```
error: attribute 'rocksSubdir' missing, at /var/src/nixpkgs/pkgs/development/interpreters/lua-5/build-lua-package.nix:121:86
(use '--show-trace' to show detailed location information)
```
When trying to build `nvim-client`.

I've also tried to revert back to using the generated `buildLuarocksPackage` and using the overrides. But it seems that this:
```
    extraVariables = ''
      WITH_SHARED_LIBUV="ON";
      LUA_BUILD_TYPE="System";
      BUILD_MODULE="ON";
      BUILD_SHARED_LIBS="ON";
      LUA_COMPAT53_DIR="${lua.pkgs.compat53}";
    '';
```
Doesn't help.

`WITH_SHARED_LIBUV="ON"` isn't detected according to:
```
CMake Error at CMakeLists.txt:66 (add_subdirectory):
  add_subdirectory given source "deps/libuv" which is not an existing
  directory.


CMake Error at CMakeLists.txt:71 (set_target_properties):
  set_target_properties Can not find target to add properties to: uv_a
```
(While `deps` dir was removed).

I can see why https://github.com/luarocks/luarocks/issues/1160 is relevant now. There are other similar issues already open - https://github.com/luarocks/luarocks/issues/509 & https://github.com/luarocks/luarocks/issues/339

~~To my view a workaround for these issues on our end is missing..~~ EDIT: See https://github.com/NixOS/nixpkgs/pull/80528#issuecomment-596111072 .

I tried using the workaround that was used in the past where we've had an ugly `sed -i CMakeLists.txt` but that still fails for me now:
```
CMake Error at CMakeLists.txt:229 (install):
  install FILES given no DESTINATION!
```
