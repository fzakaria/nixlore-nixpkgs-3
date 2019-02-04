From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Lua generate nix packages from luarocks
Date: Mon, 04 Feb 2019 10:06:46 +0000
Message-ID: <54978.rc253406141@nixpkgs.nixlore.dev>
In-Reply-To: <54978.rc253387687@nixpkgs.nixlore.dev>
References: <54978@nixpkgs.nixlore.dev> <54978.rc253387687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54978#discussion_r253406141
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update-luarocks-packages b/maintainers/scripts/update-luarocks-packages
> @@ -0,0 +1,117 @@
> [...]
> +    while IFS=, read -r pkg_name server version
> +    do
> +        if [ -z "$pkg_name" ]; then
> +            echo "Skipping empty package name" >&2
> +        fi
> +        echo "PKG $pkg_name version $version from server $server" >&2
> +        convert_pkg "$pkg_name" "$server" "$version"
> +    done < maintainers/scripts/luarocks-packages.csv

It's now possible via a "-c alternative_list.nix" flag
