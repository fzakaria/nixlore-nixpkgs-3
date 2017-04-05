From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Stage-2 cleanup
Date: Wed, 05 Apr 2017 19:33:55 +0000
Message-ID: <24645.rc110007947@nixpkgs.nixlore.dev>
In-Reply-To: <24645.rc109890813@nixpkgs.nixlore.dev>
References: <24645@nixpkgs.nixlore.dev> <24645.rc109890813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24645#discussion_r110007947
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-2-init.sh b/nixos/modules/system/boot/stage-2-init.sh
> @@ -61,45 +61,27 @@ echo "booting system configuration $systemConfig" > /dev/kmsg
> [...]
> -mkdir -m 0700 -p /root
> -chmod 0700 /root
> -mkdir -m 0755 -p /bin # for the /bin/sh symlink
> -mkdir -m 0755 -p /home
> -mkdir -m 0755 -p /etc/nixos
> +mkdir -m 0755 -p /var{,log,lib,db} /nix/var /etc/nixos/ \
> +    /run/lock /home /bin # for the /bin/sh symlink
> +install -m 0700 -d /root

Because it will both create a directory or chown existing an one.
