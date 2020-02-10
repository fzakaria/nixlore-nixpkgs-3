From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] Flake support
Date: Mon, 10 Feb 2020 21:51:10 +0000
Message-ID: <68897.rc377337676@nixpkgs.nixlore.dev>
In-Reply-To: <68897.rc375983736@nixpkgs.nixlore.dev>
References: <68897@nixpkgs.nixlore.dev> <68897.rc375983736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68897#discussion_r377337676
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-rebuild.sh b/nixos/modules/installer/tools/nixos-rebuild.sh
> @@ -358,15 +410,37 @@ fi
> [...]
> +            pathToConfig="$(readlink -f ./result)"
> +        fi
>      elif [ "$action" = build-vm ]; then
> -        pathToConfig="$(nixBuild '<nixpkgs/nixos>' -A vm -k "${extraBuildFlags[@]}")"
> +        if [[ -z $flake ]]; then
> +            pathToConfig="$(nixBuild '<nixpkgs/nixos>' -A vm -k "${extraBuildFlags[@]}")"
> +        else
> +            echo "TODO: not implemented" >&2

I've used build-vm to test the many many PRs that I've reviewed, merged, and tested. It's a very very useful tool for me.
