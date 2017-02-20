From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactor nixos-install to separate out filesystem build logic
Date: Mon, 20 Feb 2017 21:06:06 +0000
Message-ID: <23026.rc102092569@nixpkgs.nixlore.dev>
In-Reply-To: <23026.patch.d990aa716327@nixpkgs.nixlore.dev>
References: <23026@nixpkgs.nixlore.dev> <23026.patch.d990aa716327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23026#discussion_r102092569
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-install.sh b/nixos/modules/installer/tools/nixos-install.sh
> @@ -87,163 +87,52 @@ if ! test -e "$mountPoint"; then
> [...]
> -mount --rbind /sys $mountPoint/sys
> -mount --rbind / $mountPoint/tmp/root
> -mount -t tmpfs -o "mode=0755" none $mountPoint/run
> -rm -rf $mountPoint/var/run
> -ln -s /run $mountPoint/var/run
> -for f in /etc/resolv.conf /etc/hosts; do rm -f $mountPoint/$f; [ -f "$f" ] && cp -Lf $f $mountPoint/etc/; done
> -for f in /etc/passwd /etc/group;      do touch $mountPoint/$f; [ -f "$f" ] && mount --rbind -o ro $f $mountPoint/$f; done
> +set -x

Whoops, I'd obviously take this out later 😄
