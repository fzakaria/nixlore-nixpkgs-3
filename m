From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ld-wrapper: Optimize expanding rpath
Date: Wed, 09 Aug 2017 00:21:31 +0000
Message-ID: <27657.rc132065216@nixpkgs.nixlore.dev>
In-Reply-To: <27657.rc132001145@nixpkgs.nixlore.dev>
References: <27657@nixpkgs.nixlore.dev> <27657.rc132001145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27657#discussion_r132065216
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

But I'm wrong in thinking that `$out` does not start with `$NIX_STORE`. I'll ignore the argument after `-o` in the next pull request for https://github.com/NixOS/nixpkgs/pull/28021#issuecomment-321045542
