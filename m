From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] luaPackages.luv: cleanup build
Date: Thu, 27 Feb 2020 22:35:28 +0000
Message-ID: <80528.rc385411460@nixpkgs.nixlore.dev>
In-Reply-To: <80528.rc384202200@nixpkgs.nixlore.dev>
References: <80528@nixpkgs.nixlore.dev> <80528.rc384202200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80528#discussion_r385411460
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

@teto while investigating the issue with luv's CMakeLists, I've come to the conclusion that `luarocks make` sets too many cmake variables, and I don't think we can stop it from doing it. Here's the list of them extracted out of a `nix-build -A luajit.pkgs.luv` while `NIX_DEBUG = 2;` was set in luv's derivation:

```
-G"Unix Makefiles"
-DCMAKE_MODULE_LINKER_FLAGS="-shared"
-DLIBDIR="/nix/store/5wf8zrgpp199pmbbgyvkp7hc484pzrbs-luajit-2.1.0-beta3-luv-1.34.2-0/luv-1.34.2-0-rocks/luv/1.34.2-0/lib"
-DLUA_INCDIR="/nix/store/1m8vh1byjnjmjkpdidcqc37cykgsqjap-luajit-2.1.0-beta3/include/luajit-2.1"
-DLUA_LIBDIR=""
-DLUA="/nix/store/1m8vh1byjnjmjkpdidcqc37cykgsqjap-luajit-2.1.0-beta3/bin/luajit"
-DCMAKE_LIBRARY_PATH="/nix/store/1m8vh1byjnjmjkpdidcqc37cykgsqjap-luajit-2.1.0-beta3/lib:/nix/store/w89ndqsb7ig22mw5hk7k7zfvxmhx44xb-libuv-1.34.2/lib:/nix/store/1m8vh1byjnjmjkpdidcqc37cykgsqjap-luajit-2.1.0-beta3/lib:/nix/store/w89ndqsb7ig22mw5hk7k7zfvxmhx44xb-libuv-1.34.2/lib"
-DCMAKE_INCLUDE_PATH="/nix/store/1m8vh1byjnjmjkpdidcqc37cykgsqjap-luajit-2.1.0-beta3/include:/nix/store/w89ndqsb7ig22mw5hk7k7zfvxmhx44xb-libuv-1.34.2/include:/nix/store/1m8vh1byjnjmjkpdidcqc37cykgsqjap-luajit-2.1.0-beta3/include:/nix/store/w89ndqsb7ig22mw5hk7k7zfvxmhx44xb-libuv-1.34.2/include"
-DLUADIR="/nix/store/5wf8zrgpp199pmbbgyvkp7hc484pzrbs-luajit-2.1.0-beta3-luv-1.34.2-0/luv-1.34"
```

There are a couple of troubles with this:

1. `LIBDIR` is set to some distant path inside `$out` and not just `$out/lib`.
2. `LUA_LIBDIR` is empty.

In my opinion, (1) is severe and unfixable - it's hard-coded inside `luarocks make`. I think `luarocks make` can't even imagine itself running a cmake command that will imply installing files in a `$prefix/lib` instead of `$prefix/${rockname-version}-rocks/${rockname}/${version}/lib`. Even if we'll fix the original issue `cp` error this PR was written for, I doubt that `neovim` will be able to find pkg-config files for luv inside the standard `${luv}/lib` path.

I'm not sure what's the effects of (2) but I don't like it either.

This is very messy indeed, most likely because `luarocks` doesn't expect packages that provide headers and shared libraries someone (or a project like neovim) would expect to find in the standard locations. And I think I realize now that according to this behavior, the original design of luv's CMakeLists files chose to make the BUILD_MODULE and BUILD_SHARED_LIBS colliding.

While writing this, I think perhaps we should provide a `libluv` package in `lua-packages.nix` that will use `stdenv.mkDerivation` and that will be used by neovim along with another `luv` package that we'll only override, just as before.
