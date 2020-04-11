From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer: Make nixos-rebuild test and dry-activate not create a symlink in the current directory
Date: Sat, 11 Apr 2020 16:01:34 +0000
Message-ID: <84996.rc407080094@nixpkgs.nixlore.dev>
In-Reply-To: <84996.patch.6b185498fd32@nixpkgs.nixlore.dev>
References: <84996@nixpkgs.nixlore.dev> <84996.patch.6b185498fd32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84996#discussion_r407080094
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-rebuild.sh b/nixos/modules/installer/tools/nixos-rebuild.sh
> @@ -422,13 +422,22 @@ if [ -z "$rollback" ]; then
> [...]
>              pathToConfig="$(nixBuild '<nixpkgs/nixos>' -A system -k "${extraBuildFlags[@]}")"
>          else
>              nix build "$flake#$flakeAttr.config.system.build.toplevel" "${extraBuildFlags[@]}" "${lockFlags[@]}"
>              pathToConfig="$(readlink -f ./result)"
>          fi
> +    elif [ "$action" = test -o "$action" = dry-build -o "$action" = dry-activate ]; then
> +        if [[ -z $flake ]]; then
> +            pathToConfig="$(nixBuild '<nixpkgs/nixos>' --no-out-link -A system -k "${extraBuildFlags[@]}")"

Wouldn't it be easier to just add `--no-out-link` to `extraBuildFlags`?
