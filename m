From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: elevate privileges when necessary
Date: Wed, 13 Mar 2019 03:45:29 +0000
Message-ID: <57333.rc264965726@nixpkgs.nixlore.dev>
In-Reply-To: <57333.patch.a8db0437d0e1@nixpkgs.nixlore.dev>
References: <57333@nixpkgs.nixlore.dev> <57333.patch.a8db0437d0e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57333#discussion_r264965726
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-rebuild.sh b/nixos/modules/installer/tools/nixos-rebuild.sh
> @@ -97,6 +97,15 @@ while [ "$#" -gt 0 ]; do
>  done
>  
>  
> +# if necessary, request elevated privileges early on
> +if [ "$action" = switch -o "$action" = boot -o "$action" = test -o "$upgrade" = 1 ]; then
> +       if [ $EUID != 0 ]; then
> +               sudo "$0" "$origArgs"

Not all systems have sudo, please consider falling back to su.
