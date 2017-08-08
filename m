From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ld-wrapper: Optimize expanding rpath
Date: Tue, 08 Aug 2017 21:39:35 +0000
Message-ID: <27657.rc132040289@nixpkgs.nixlore.dev>
In-Reply-To: <27657.rc132001145@nixpkgs.nixlore.dev>
References: <27657@nixpkgs.nixlore.dev> <27657.rc132001145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27657#discussion_r132040289
X-GitHub-Login: Ericson2314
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

Hmm true.
