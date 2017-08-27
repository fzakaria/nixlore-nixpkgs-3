From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linux-testing-bcachefs: init at 87a9a6e
Date: Sun, 27 Aug 2017 07:23:02 +0000
Message-ID: <25603.rc135404577@nixpkgs.nixlore.dev>
In-Reply-To: <25603.patch.3bb7522d5c90@nixpkgs.nixlore.dev>
References: <25603@nixpkgs.nixlore.dev> <25603.patch.3bb7522d5c90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25603#discussion_r135404577
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1-init.sh b/nixos/modules/system/boot/stage-1-init.sh
> @@ -221,6 +221,9 @@ checkFS() {
>      # Don't check resilient COWs as they validate the fs structures at mount time
>      if [ "$fsType" = btrfs -o "$fsType" = zfs ]; then return 0; fi
>  
> +    # Skip fsck for bcachefs - not implemented yet.
> +    if [ "$fsType" = bcachefs ]; then return 0; fi

Can this check be removed again since you have added `fsck.bcachefs`?
