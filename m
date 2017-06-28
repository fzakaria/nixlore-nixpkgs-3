From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Force check the filesystem before resizing
Date: Wed, 28 Jun 2017 14:44:01 +0000
Message-ID: <26912.rc124560830@nixpkgs.nixlore.dev>
In-Reply-To: <26912.patch.899e2b5748e7@nixpkgs.nixlore.dev>
References: <26912@nixpkgs.nixlore.dev> <26912.patch.899e2b5748e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26912#discussion_r124560830
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1-init.sh b/nixos/modules/system/boot/stage-1-init.sh
> @@ -301,6 +301,7 @@ mountFS() {
>          *x-nixos.autoresize*)
>              if [ "$fsType" = ext2 -o "$fsType" = ext3 -o "$fsType" = ext4 ]; then

This can better be written with a case statement.
