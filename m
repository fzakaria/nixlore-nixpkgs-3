From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Adds support xen domU lightweight containers
Date: Tue, 16 Jan 2018 15:38:21 +0000
Message-ID: <33922.rc161794784@nixpkgs.nixlore.dev>
In-Reply-To: <33922.rc161698578@nixpkgs.nixlore.dev>
References: <33922@nixpkgs.nixlore.dev> <33922.rc161698578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33922#discussion_r161794784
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

I’ll need some guidance here. How do I set initScripts.enabled to true if usePvKernel is set to true? Unless the user configured usePvKernel = true; initScripts.enabled = false;

usePvKernel basically implies that initScripts are used as the kernels initrd will very likely expect to find /sbin/init as the standard common entry point for the guest.
