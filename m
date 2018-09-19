From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] force to turn off services.timesyncd.enable
Date: Wed, 19 Sep 2018 16:35:40 +0000
Message-ID: <46902.rc218876751@nixpkgs.nixlore.dev>
In-Reply-To: <46902.rc218875455@nixpkgs.nixlore.dev>
References: <46902@nixpkgs.nixlore.dev> <46902.rc218875455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46902#discussion_r218876751
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -529,7 +529,7 @@ in
>      boot.initrd.luks.devices = mkVMOverride {};
>  
>      # Don't run ntpd in the guest.  It should get the correct time from KVM.
> -    services.timesyncd.enable = false;
> +    services.timesyncd.enable = lib.mkForce false;

@Mic92 I'm setting this in my own configuration.nix.

but i see that this is already enabled when you are not in container. I guess I'm enabling it for nothing since it is already true on my laptop.

Sorry for bothering, I will close this PR.
