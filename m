From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.nvim-client: 0.2.0-1 -> 0.2.2-1
Date: Wed, 26 Feb 2020 09:16:52 +0000
Message-ID: <81101.rc384362364@nixpkgs.nixlore.dev>
In-Reply-To: <81101.patch.fb17ef867d6a@nixpkgs.nixlore.dev>
References: <81101@nixpkgs.nixlore.dev> <81101.patch.fb17ef867d6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81101#discussion_r384362364
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
> @@ -1432,17 +1432,17 @@ moonscript = buildLuarocksPackage {
> [...]
> -    url    = https://luarocks.org/nvim-client-0.2.0-1.src.rock;
> -    sha256 = "1ah9mjvz28hrbwnyb5n60znz3m0m41rn7jpnxwfx773cys3skidx";
> +    url    = https://luarocks.org/nvim-client-0.2.2-1.src.rock;
> +    sha256 = "0bgx94ziiq0004zw9lz2zb349xaqs5pminqd8bwdrfdnfjnbp8x0";
>    };
>    disabled = (luaOlder "5.1");
> -  propagatedBuildInputs = [ lua mpack luv coxpcall ];
> +  propagatedBuildInputs = [ super.lua mpack luv coxpcall ];

```suggestion
  propagatedBuildInputs = [ lua mpack luv coxpcall ];
```

That wasn't needed :)
