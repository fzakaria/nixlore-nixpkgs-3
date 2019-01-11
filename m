From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-rebuild: allow to override builders
Date: Fri, 11 Jan 2019 11:12:42 +0000
Message-ID: <53801.rc247080450@nixpkgs.nixlore.dev>
In-Reply-To: <53801.patch.e40bfa4d850e@nixpkgs.nixlore.dev>
References: <53801@nixpkgs.nixlore.dev> <53801.patch.e40bfa4d850e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53801#discussion_r247080450
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-rebuild.sh b/nixos/modules/installer/tools/nixos-rebuild.sh
> @@ -53,11 +53,11 @@ while [ "$#" -gt 0 ]; do
> [...]
>          extraBuildFlags+=("$i")
>          ;;
> -      --max-jobs|-j|--cores|-I)
> +      --max-jobs|-j|--cores|-I|--builders)
>          j="$1"; shift 1
>          extraBuildFlags+=("$i" "$j")
>          ;;
> -      --show-trace|--no-build-hook|--keep-failed|-K|--keep-going|-k|--verbose|-v|-vv|-vvv|-vvvv|-vvvvv|--fallback|--repair|--no-build-output|-Q|-j*)

`--no-build-hook` is no longer accepted since nix 2.0.
