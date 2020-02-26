From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] luaPackages.luv: cleanup build
Date: Wed, 26 Feb 2020 00:04:44 +0000
Message-ID: <80528.rc384202200@nixpkgs.nixlore.dev>
In-Reply-To: <80528.patch.29018e4b90b4@nixpkgs.nixlore.dev>
References: <80528@nixpkgs.nixlore.dev> <80528.patch.29018e4b90b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80528#discussion_r384202200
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

this doesn't appear as a lua module anymore, thus installation of luaPackages.nvim-client fails. You can add toLuaModule() but it triggers another issue. Also it doesn't seem to install lua files anymore does it ?
