From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: support --upgrade-all and document --upgrade
Date: Wed, 25 Mar 2020 01:32:54 +0000
Message-ID: <83327.rc397559904@nixpkgs.nixlore.dev>
In-Reply-To: <83327.patch.83e24697be62@nixpkgs.nixlore.dev>
References: <83327@nixpkgs.nixlore.dev> <83327.patch.83e24697be62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83327#discussion_r397559904
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-rebuild.sh b/nixos/modules/installer/tools/nixos-rebuild.sh
> @@ -221,17 +226,23 @@ if [ "$action" = switch -o "$action" = boot -o "$action" = test ]; then
> [...]
> +        if [[ "$channel_name" == "nixos" ]]; then
> +            nix-channel --update "$channel_name"
> +        elif [ -e "$channelpath/.update-on-nixos-rebuild" ]; then
> +            nix-channel --update "$channel_name"
> +        elif [[ -n $upgrade_all ]] ; then
> +            nix-channel --update "$channel_name"
>          fi
> -    done

:thinking:
