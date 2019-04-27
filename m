From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lua: merge lua5.X interpreters
Date: Sat, 27 Apr 2019 07:58:25 +0000
Message-ID: <59919.rc279147339@nixpkgs.nixlore.dev>
In-Reply-To: <59919.rc279146251@nixpkgs.nixlore.dev>
References: <59919@nixpkgs.nixlore.dev> <59919.rc279146251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59919#discussion_r279147339
X-GitHub-Login: 7c6f434c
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

Mwahaha that's what happens when you remove FIXME without looking around why it was there! (Not that it matters)
