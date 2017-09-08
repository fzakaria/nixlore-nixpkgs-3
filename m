From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-install: re-enable --chroot option
Date: Fri, 08 Sep 2017 14:35:22 +0000
Message-ID: <28777.rc137806405@nixpkgs.nixlore.dev>
In-Reply-To: <28777.rc137579265@nixpkgs.nixlore.dev>
References: <28777@nixpkgs.nixlore.dev> <28777.rc137579265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28777#discussion_r137806405
X-GitHub-Login: pbogdan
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

AFAICT those don't exist until `nixos-prepare-root` is ran later on in the installer, and installation starts off with more or less empty `$mountPoint`:
```
$ nix-build "nixos/release-combined.nix" -A nixos.tests.installer.simple.x86_64-linux
# bunch of noise omitted
machine: must succeed: nixos-install < /dev/null >&2
machine# > > > > > > > > > > > > > > > > > > > > > > > > > > > > > > > mount: /mnt/dev: mount point does not exist.
machine: exit status 32
machine: output:
error: command `nixos-install < /dev/null >&2' did not succeed (exit code 32)
command `nixos-install < /dev/null >&2' did not succeed (exit code 32)
```
