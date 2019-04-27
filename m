From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lua: merge lua5.X interpreters
Date: Sat, 27 Apr 2019 08:11:35 +0000
Message-ID: <59919.rc279147743@nixpkgs.nixlore.dev>
In-Reply-To: <59919.rc279146251@nixpkgs.nixlore.dev>
References: <59919@nixpkgs.nixlore.dev> <59919.rc279146251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59919#discussion_r279147743
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/default.nix b/pkgs/development/interpreters/lua-5/default.nix
> @@ -29,44 +25,36 @@ in rec {
>        sed -e 's/ALL_T *= */& $(LUA_SO)/' -i src/Makefile
>      '';
>  
> -    # a grep a
>      postBuild = stdenv.lib.optionalString (!stdenv.isDarwin) ''
>        set -x

arf it wasn't. Damn shell expansion rules ! reverted my cosmetic-induced bug.
