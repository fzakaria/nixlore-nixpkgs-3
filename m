From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: support --upgrade-all and document --upgrade
Date: Wed, 25 Mar 2020 01:34:28 +0000
Message-ID: <83327.rc397560400@nixpkgs.nixlore.dev>
In-Reply-To: <83327.rc397559904@nixpkgs.nixlore.dev>
References: <83327@nixpkgs.nixlore.dev> <83327.rc397559904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83327#discussion_r397560400
X-GitHub-Login: grahamc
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

![](http://bungalower.com/wp-content/uploads/2016/12/Shame.gif)
