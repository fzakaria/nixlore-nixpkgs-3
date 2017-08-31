From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-install: re-enable --chroot option
Date: Thu, 31 Aug 2017 06:25:24 +0000
Message-ID: <28777.rc136254160@nixpkgs.nixlore.dev>
In-Reply-To: <28777.patch.186c120bed6b@nixpkgs.nixlore.dev>
References: <28777@nixpkgs.nixlore.dev> <28777.patch.186c120bed6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28777#discussion_r136254160
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-install.sh b/nixos/modules/installer/tools/nixos-install.sh
> @@ -102,16 +102,37 @@ fi
> [...]
>  export NIX_PATH="nixpkgs=$nixpkgs:nixos-config=$mountPoint/$NIXOS_CONFIG"
>  unset NIXOS_CONFIG
>  
> -# TODO: do I need to set NIX_SUBSTITUTERS here or is the --option binary-caches above enough?
> +# Set up some bind mounts we'll want regardless of chroot or not
> +mount --rbind /dev $mountPoint/dev
> +mount --rbind /proc $mountPoint/proc
> +mount --rbind /sys $mountPoint/sys

Is the `mountPoint ` chosen by users? I wonder if it make sense to quote it.
