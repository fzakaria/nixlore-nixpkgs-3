From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] luaPackages.luv: cleanup build
Date: Thu, 27 Feb 2020 11:39:41 +0000
Message-ID: <80528.rc385073766@nixpkgs.nixlore.dev>
In-Reply-To: <80528.rc384202200@nixpkgs.nixlore.dev>
References: <80528@nixpkgs.nixlore.dev> <80528.rc384202200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80528#discussion_r385073766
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

> Looks to me that the error you have might be because SHAREDLIBS_INSTALL_INC_DIR is empty ?

Correct, I tried to debug this from within luv's repo and I've failed to reproduce. I think I can narrow down the issue to here:

https://github.com/luvit/luv/blob/0938751421a1a1d73f5c98f1539a1f5a1c8d63e7/CMakeLists.txt#L203-L206

In comparison, the cmake variable `INSTALL_LIB_DIR` is set here: https://github.com/luvit/luv/blob/0938751421a1a1d73f5c98f1539a1f5a1c8d63e7/CMakeLists.txt#L86

I tried patching locally by adding an `INCDIR` (as an equivallent to `LIBDIR`) both here ^ and in the rockspec but it seems that `luarocks make` doesn't set this variable..
