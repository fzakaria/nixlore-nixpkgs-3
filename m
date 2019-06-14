From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Lua/luarocks packaging improvements
Date: Fri, 14 Jun 2019 03:54:50 +0000
Message-ID: <63108.rc293651570@nixpkgs.nixlore.dev>
In-Reply-To: <63108.rc293649614@nixpkgs.nixlore.dev>
References: <63108@nixpkgs.nixlore.dev> <63108.rc293649614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63108#discussion_r293651570
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update-luarocks-packages b/maintainers/scripts/update-luarocks-packages
> @@ -72,43 +70,61 @@ FOOTER="
> [...]
> +    if [[ -n $server ]]; then
> +        luarocks_args+=("--only-server=$server")
> +    fi
> +    if [[ -n $maintainers ]]; then
> +        luarocks_args+=("--maintainers=$maintainers")
> +    fi
> +    if [[ -n $lua_version ]]; then
> +        luarocks_args+=("--lua-dir=$(nix path-info "nixpkgs.$lua_version")/bin")

Thats true. `nix-build` itself returns the derivation store path anyway, so I think it could just use it instead of path-info. I'll give that a try in a bit.
