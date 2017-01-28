From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Adding setcap-wrapper functionality to Nix
Date: Sat, 28 Jan 2017 02:56:21 +0000
Message-ID: <16654.rc98322474@nixpkgs.nixlore.dev>
In-Reply-To: <16654.rc97975305@nixpkgs.nixlore.dev>
References: <16654@nixpkgs.nixlore.dev> <16654.rc97975305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16654#discussion_r98322474
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-install.sh b/nixos/modules/installer/tools/nixos-install.sh
> @@ -92,13 +92,14 @@ fi
> [...]
> +mkdir -m 0755 -p $mountPoint/var/permissions-wrappers
>  mkdir -m 0700 -p $mountPoint/root
>  mount --rbind /dev $mountPoint/dev
>  mount --rbind /proc $mountPoint/proc
>  mount --rbind /sys $mountPoint/sys
>  mount --rbind / $mountPoint/tmp/root
>  mount -t tmpfs -o "mode=0755" none $mountPoint/run
> +mount -t tmpfs -o "mode=0755" none $mountPoint/var/permissions-wrappers

@teh yeah I do not think this is necessary. Thanks for pointing it out.
