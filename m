From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Stage-2 cleanup
Date: Wed, 05 Apr 2017 11:26:02 +0000
Message-ID: <24645.rc109890808@nixpkgs.nixlore.dev>
In-Reply-To: <24645.patch.62c79a1de8e5@nixpkgs.nixlore.dev>
References: <24645@nixpkgs.nixlore.dev> <24645.patch.62c79a1de8e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24645#discussion_r109890808
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-2-init.sh b/nixos/modules/system/boot/stage-2-init.sh
> @@ -71,22 +71,17 @@ fi
> [...]
> -mkdir -m 0700 -p /root
> -chmod 0700 /root
> -mkdir -m 0755 -p /bin # for the /bin/sh symlink
> -mkdir -m 0755 -p /home
> -mkdir -m 0755 -p /etc/nixos
> +mkdir -m 0755 -p /var{,log,lib,db} /nix/var /etc/nixos/ \
> +    /run/lock /home /bin # for the /bin/sh symlink
> +install -m 0700 -d /root

any reason of using `install` over `chmod` here?
