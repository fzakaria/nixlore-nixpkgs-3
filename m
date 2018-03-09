From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] luaposix: 33.4.0 -> 34.0.4, add dependencies
Date: Fri, 09 Mar 2018 11:28:50 +0000
Message-ID: <35581.rc173426787@nixpkgs.nixlore.dev>
In-Reply-To: <35581.rc173425149@nixpkgs.nixlore.dev>
References: <35581@nixpkgs.nixlore.dev> <35581.rc173425149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35581#discussion_r173426787
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
> @@ -270,22 +299,38 @@ let
> [...]
>        repo = "luaposix";
>        rev = "release-v${version}";
> -      sha256 = "0y531p54lx2yf243bcsyp6sv8fvbqidp20yry0xvb85p8zw9dlrq";
> +      sha256 = "0p5583vidsm7s97zihf47c34vscwgbl86axrnj44j328v45kxb2z";
>      };
>  
> -    buildInputs = [ perl ];
> +    propagatedBuildInputs = [ std.normalize bit32 ];

Seems like luaposix library doesn't check if running under lua5.2, it loads bit32 lib every time. I would leave it.
