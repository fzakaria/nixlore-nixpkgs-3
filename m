From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Stage-2 cleanup
Date: Wed, 05 Apr 2017 19:41:53 +0000
Message-ID: <24645.rc110009587@nixpkgs.nixlore.dev>
In-Reply-To: <24645.rc109890492@nixpkgs.nixlore.dev>
References: <24645@nixpkgs.nixlore.dev> <24645.rc109890492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24645#discussion_r110009587
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-2-init.sh b/nixos/modules/system/boot/stage-2-init.sh
> @@ -71,22 +71,17 @@ fi
>  
>  
>  # Provide a /etc/mtab.
> -mkdir -m 0755 -p /etc
> -test -e /etc/fstab || touch /etc/fstab # to shut up mount
> +test -e /etc/fstab || install -D /dev/null /etc/fstab # to shut up mount

reverted.
