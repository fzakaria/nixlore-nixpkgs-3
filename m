From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Adds support xen domU lightweight containers
Date: Tue, 16 Jan 2018 13:46:06 +0000
Message-ID: <33922.rc161760055@nixpkgs.nixlore.dev>
In-Reply-To: <33922.rc161698578@nixpkgs.nixlore.dev>
References: <33922@nixpkgs.nixlore.dev> <33922.rc161698578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33922#discussion_r161760055
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/init-script/init-script.nix b/nixos/modules/system/boot/loader/init-script/init-script.nix
> @@ -22,7 +22,10 @@ in
>      boot.loader.initScript = {
>  
>        enable = mkOption {
> -        default = false;
> +        # When being booted in as a xen domU
> +        # with a provided kernel and initrd,
> +        # we need the /sbin/init script.
> +        default = config.boot.usePvKernel;

I did this here because the same was done for `grub` and `isContainer` in
https://github.com/angerman/nixpkgs/blob/608eaeaeab10593a3f661e9e1012286febbaeb45/nixos/modules/system/boot/loader/grub/grub.nix#L92-L98

The `xen-domU.nix` sets up a xen guest, but expects it to have a boot loader. The situation I am in is in between what xen-domU offers and what the isContainer flags does. However the isContainer flag expects to be a container on a nixOS host.
