From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] debian-patches.sh: clean up maintainer script
Date: Sun, 19 Mar 2017 17:41:51 +0000
Message-ID: <23759.rc106813254@nixpkgs.nixlore.dev>
In-Reply-To: <23759.patch.692e8ae74d8d@nixpkgs.nixlore.dev>
References: <23759@nixpkgs.nixlore.dev> <23759.patch.692e8ae74d8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23759#discussion_r106813254
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/debian-patches.sh b/maintainers/scripts/debian-patches.sh
> @@ -22,11 +22,11 @@ in
> [...]
> -    echo "  {"
> +    url=${prefix}/${deb_patches[$i]}
> +    sha256=$(nix-prefetch-url "$url") &&
> +    echo '  {'
>      echo "    url = \"\${prefix}/${deb_patches[$i]}\";"
>      echo "    sha256 = \"$sha256\";"
> -    echo "  }"
> +    echo '  }'

Why would you want to change the quote type here?
