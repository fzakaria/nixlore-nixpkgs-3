From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-install: re-enable --chroot option
Date: Tue, 26 Sep 2017 17:03:56 +0000
Message-ID: <28777.rc141119872@nixpkgs.nixlore.dev>
In-Reply-To: <28777.rc141072857@nixpkgs.nixlore.dev>
References: <28777@nixpkgs.nixlore.dev> <28777.rc141072857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28777#discussion_r141119872
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-install.sh b/nixos/modules/installer/tools/nixos-install.sh
> @@ -102,16 +102,41 @@ fi
> [...]
>  export NIX_PATH="nixpkgs=$nixpkgs:nixos-config=$mountPoint/$NIXOS_CONFIG"
>  unset NIXOS_CONFIG
>  
> -# TODO: do I need to set NIX_SUBSTITUTERS here or is the --option binary-caches above enough?
> -
> +# These get created in nixos-prepare-root as well, but we want to make sure they're here in case we're
> +# running with --chroot. TODO: --chroot should just be split into a separate tool.
> +mkdir -m 0755 -p "$mountPoint/dev" "$mountPoint/proc" "$mountPoint/sys"

@copumpkin LGTM, checked with `nixos.tests.installer.simple.x86_64-linux` and `--chroot` on a fresh install and everything is working AFAICT.
