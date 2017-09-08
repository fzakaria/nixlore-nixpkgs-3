From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-install: re-enable --chroot option
Date: Fri, 08 Sep 2017 15:17:49 +0000
Message-ID: <28777.rc137816852@nixpkgs.nixlore.dev>
In-Reply-To: <28777.rc137579265@nixpkgs.nixlore.dev>
References: <28777@nixpkgs.nixlore.dev> <28777.rc137579265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28777#discussion_r137816852
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-install.sh b/nixos/modules/installer/tools/nixos-install.sh
> @@ -102,16 +102,37 @@ fi
> [...]
>  unset NIXOS_CONFIG
>  
> -# TODO: do I need to set NIX_SUBSTITUTERS here or is the --option binary-caches above enough?
> -
> +# Set up some bind mounts we'll want regardless of chroot or not
> +mount --rbind /dev "$mountPoint/dev"
> +mount --rbind /proc "$mountPoint/proc"
> +mount --rbind /sys "$mountPoint/sys"

@pbogdan that's why I consider this option to be pretty awkward, but my understanding is that you're only expected to run `--chroot` on an "installed" (i.e., you've already run install on it once at some point in the past) `$mountPoint`. It really doesn't feel to me like this functionality belongs in the installer itself, but rather in an adjoining tool that's called something like "poke-around-post-install.sh", but I didn't want to break the existing interface so that's why it's here.

So at that point, `$mountPoint` has the folders. I think?
