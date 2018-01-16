From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Adds support xen domU lightweight containers
Date: Tue, 16 Jan 2018 09:24:38 +0000
Message-ID: <33922.rc161698578@nixpkgs.nixlore.dev>
In-Reply-To: <33922.patch.505471a35dd3@nixpkgs.nixlore.dev>
References: <33922@nixpkgs.nixlore.dev> <33922.patch.505471a35dd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33922#discussion_r161698578
X-GitHub-Login: Mic92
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

Every user with PV Kernel would now have to regenerate the manual when you override the default option.
I would rather override this in a module or profile using `mkOverride`.
 We also have `nixos/modules/virtualisation/xen-domU.nix` file, how is this related to your property?
