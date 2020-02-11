From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] Flake support
Date: Tue, 11 Feb 2020 02:39:02 +0000
Message-ID: <68897.rc377424594@nixpkgs.nixlore.dev>
In-Reply-To: <68897.rc375983736@nixpkgs.nixlore.dev>
References: <68897@nixpkgs.nixlore.dev> <68897.rc375983736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68897#discussion_r377424594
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

Do you mean people can just do?
```
nix run vm -f '<nixpkgs/nixos>' --arg configuration "$PWD/configuration.nix" -c run-nixos-vm
