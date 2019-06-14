From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Lua/luarocks packaging improvements
Date: Fri, 14 Jun 2019 03:40:39 +0000
Message-ID: <63108.rc293649991@nixpkgs.nixlore.dev>
In-Reply-To: <63108.patch.671e53af6736@nixpkgs.nixlore.dev>
References: <63108@nixpkgs.nixlore.dev> <63108.patch.671e53af6736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63108#discussion_r293649991
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update-luarocks-packages b/maintainers/scripts/update-luarocks-packages
> @@ -72,43 +70,61 @@ FOOTER="
> [...]
> -    convert_pkg "$nix_pkg_name" "$lua_pkg_name" "$server" "$pkg_version" "$luaversion"
> -done < "$CSV_FILE"
> +export -f convert_pkg
> +export SHELL=bash
> +# Read each line in the csv file and run convert_pkg for each, in parallel
> +# 10 is a pretty arbitrary number of simultaneous jobs, but it is generally
> +# impolite to hit a webserver with *too* many simultaneous connections :)
> +parallel --group --keep-order --halt now,fail=1 --jobs 10 --colsep ',' convert_pkg {} <"$CSV_FILE" | tee -a "$TMP_FILE"

maybe set the 10 as a top level variable to help debug issues (to disable parralel or to set it to 1 job)
