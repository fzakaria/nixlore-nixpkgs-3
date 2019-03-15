From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nspr: patch out timestamp-based impurities
Date: Fri, 15 Mar 2019 09:28:22 +0000
Message-ID: <57552.rc265904111@nixpkgs.nixlore.dev>
In-Reply-To: <57552.patch.699e5d50d30c@nixpkgs.nixlore.dev>
References: <57552@nixpkgs.nixlore.dev> <57552.patch.699e5d50d30c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57552#discussion_r265904111
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nspr/default.nix b/pkgs/development/libraries/nspr/default.nix
> @@ -17,6 +17,13 @@ stdenv.mkDerivation {
> [...]
>      cd nspr
> +
> +    # Avoid timestamp-based impurities
> +    find . -name Makefile.in -print0 | \
> +      xargs -0I '{}' \
> +        sed -i '{}' \
> +          -e "s/shell date /shell date -d '@0' /" \
> +          -e "s/^SH_NOW = .*$/SH_NOW = 0/"

This will silently fail when it doesn't apply anymore. 

Could we instead craft a patch that uses [SOURCE_DATE_EPOCH](https://reproducible-builds.org/docs/source-date-epoch/)?

This should probably something upstream would be interested in, too.
