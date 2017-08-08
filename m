From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ld-wrapper: Optimize expanding rpath
Date: Tue, 08 Aug 2017 20:55:03 +0000
Message-ID: <27657.rc132029343@nixpkgs.nixlore.dev>
In-Reply-To: <27657.rc132001145@nixpkgs.nixlore.dev>
References: <27657@nixpkgs.nixlore.dev> <27657.rc132001145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27657#discussion_r132029343
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/ld-wrapper.sh b/pkgs/build-support/cc-wrapper/ld-wrapper.sh
> @@ -60,127 +62,102 @@ fi
> [...]
> +                case "$p" in
> +                    -L/*)
> +                        libDirs+=("${p:2}")
> +                        ;;
> +                    -l?*)
> +                        libs["lib${p:2}.so"]=1
> +                        ;;
> +                    "$NIX_STORE"/*.so | "$NIX_STORE"/*.so.*)

Some options do not require an argument, so this check would be incorrect. The idea behind the current option parser is that the path after `-o` and possibly other options, except `-dynamic-linker` and `-plugin`, can not start with `$NIX_STORE` and will not be added to rpath. Only when `ld` is invoked outside `nix-build` environment where `$NIX_STORE` is unset `ld` may add extra rpaths. This is worth fixing by adding `-o` alongside `-plugin` above.
