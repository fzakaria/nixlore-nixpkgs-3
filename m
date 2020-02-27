From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] luaPackages.luv: cleanup build
Date: Thu, 27 Feb 2020 21:47:07 +0000
Message-ID: <80528.rc385390231@nixpkgs.nixlore.dev>
In-Reply-To: <80528.rc384202200@nixpkgs.nixlore.dev>
References: <80528@nixpkgs.nixlore.dev> <80528.rc384202200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80528#discussion_r385390231
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
> @@ -99,6 +99,51 @@ with self; {
>  
>    luarocks-nix = callPackage ../development/tools/misc/luarocks/luarocks-nix.nix { };
>  
> +  luv = pkgs.stdenv.mkDerivation rec {

haha sry for that, SHAREDLIBS_INSTALL_INC_DIR comes from either INSTALL_INC_DIR (which seems never defined ?) or ${CMAKE_INSTALL_PREFIX}/include/luv https://github.com, all of those in if/else. `luarocks make` is pretty straightforward, it just calls cmake with the `variables` defined in the rockspec see  /luarocks/luarocks/blob/master/src/luarocks/build/cmake.lua . The best way IMO (fastest/cleanest) is to keep nixpkgs as is (or almost) but just let luv correctly install the library. Improving luv's CMakeList readibility concerning SHAREDLIBS_INSTALL_INC_DIR would be a good idea. Thanks for the help so far.
