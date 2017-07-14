From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub module: assume /nix/store is a bind mount even if it is not read only
Date: Fri, 14 Jul 2017 10:09:43 +0000
Message-ID: <27367.rc127426405@nixpkgs.nixlore.dev>
In-Reply-To: <27367.rc127393540@nixpkgs.nixlore.dev>
References: <27367@nixpkgs.nixlore.dev> <27367.rc127393540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27367#discussion_r127426405
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/install-grub.pl b/nixos/modules/system/boot/loader/grub/install-grub.pl
> @@ -122,7 +122,7 @@ sub GetFs {
>          my @superOptions = split /,/, $fields[$n + 2];
>  
>          # Skip the read-only bind-mount on /nix/store.
> -        next if $mountPoint eq "/nix/store" && (grep { $_ eq "rw" } @superOptions) && (grep { $_ eq "ro" } @mountOptions);

they refer to the same device as another mountpoint which is a prefix.
My perl knowledge would be insufficient to implement this, though.
