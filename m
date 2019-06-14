From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Lua/luarocks packaging improvements
Date: Fri, 14 Jun 2019 03:40:13 +0000
Message-ID: <63108.rc293649937@nixpkgs.nixlore.dev>
In-Reply-To: <63108.patch.671e53af6736@nixpkgs.nixlore.dev>
References: <63108@nixpkgs.nixlore.dev> <63108.patch.671e53af6736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63108#discussion_r293649937
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update-luarocks-packages b/maintainers/scripts/update-luarocks-packages
> @@ -72,43 +70,61 @@ FOOTER="
> [...]
> +    fi
> +    luarocks_args+=("$lua_pkg_name")
> +    if [[ -n $pkg_version ]]; then
> +        luarocks_args+=("$pkg_version")
> +    fi
> +    echo "Running 'luarocks ${luarocks_args[*]}'" >&2
> +    if drv="$nix_pkg_name = $(luarocks "${luarocks_args[@]}")"; then
> +        # echo "$drv" | tee -a "$TMP_FILE"

remove the commented
