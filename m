From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Neovim: 0.3.8 -> 0.4.2
Date: Mon, 16 Sep 2019 08:44:02 +0000
Message-ID: <68882.rc324561796@nixpkgs.nixlore.dev>
In-Reply-To: <68882.rc324560982@nixpkgs.nixlore.dev>
References: <68882@nixpkgs.nixlore.dev> <68882.rc324560982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68882#discussion_r324561796
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/default.nix b/pkgs/applications/editors/neovim/default.nix
> @@ -13,21 +13,21 @@ with stdenv.lib;
>  
>  let
>    neovimLuaEnv = lua.withPackages(ps:
> -    (with ps; [ mpack lpeg luabitop ]
> +    (with ps; [ compat53 lpeg luabitop luv luv-dev mpack ]

cc @gloaming 
I'll try to remove it and build
