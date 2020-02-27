From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] luaPackages.luv: cleanup build
Date: Thu, 27 Feb 2020 21:51:00 +0000
Message-ID: <80528.rc385392064@nixpkgs.nixlore.dev>
In-Reply-To: <80528.rc384202200@nixpkgs.nixlore.dev>
References: <80528@nixpkgs.nixlore.dev> <80528.rc384202200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80528#discussion_r385392064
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

I see. Then the issue is that `luarocks make` doesn't play nice with `luv`'s current `CMakeLists.txt`. You've convinced me that we should contact them once more, but I'm not sure how to explain this to them..
