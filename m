From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] force to turn off services.timesyncd.enable
Date: Wed, 19 Sep 2018 16:36:10 +0000
Message-ID: <46902.rc218876906@nixpkgs.nixlore.dev>
In-Reply-To: <46902.rc218875455@nixpkgs.nixlore.dev>
References: <46902@nixpkgs.nixlore.dev> <46902.rc218875455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46902#discussion_r218876906
X-GitHub-Login: Mic92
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

Ah the user might. But do we really want a higher priority instead of a lower one? There valid use cases also to test timesyncd in a vm. `services.timesyncd.enable = lib.mkDefault false;`
