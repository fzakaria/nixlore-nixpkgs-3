From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: elevate privileges when necessary
Date: Thu, 16 May 2019 12:34:41 +0000
Message-ID: <57333.rc284682869@nixpkgs.nixlore.dev>
In-Reply-To: <57333.rc284682436@nixpkgs.nixlore.dev>
References: <57333@nixpkgs.nixlore.dev> <57333.rc284682436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57333#discussion_r284682869
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-rebuild.sh b/nixos/modules/installer/tools/nixos-rebuild.sh
> @@ -97,6 +97,20 @@ while [ "$#" -gt 0 ]; do
>  done
>  
>  
> +# if necessary, request elevated privileges early on
> +if [ "$action" = switch -o "$action" = boot -o "$action" = test -o "$upgrade" = 1 ]; then
> +    if [ $EUID != 0 ]; then
> +    	if [ -x "$(which sudo 2>/dev/null)" ]; then
> +            sudo "$0" "$origArgs"

Also I don't think "$origArgs" works, it should be `"${origArgs[@]}"`.
