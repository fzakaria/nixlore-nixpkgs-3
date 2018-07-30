From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS is unable to boot when a disk fails to mount
Date: Mon, 30 Jul 2018 17:38:59 +0000
Message-ID: <32588.c408948162@nixpkgs.nixlore.dev>
In-Reply-To: <32588@nixpkgs.nixlore.dev>
References: <32588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32588#issuecomment-408948162
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested again and can't reproduce the problem now. Have not applied any fix mentioned here.

What i **have** done is generating a new hardware-configuration with `nixos-generate-config`.

from /etc/nixos/hardware-configuration.nix:
```
  boot.initrd.availableKernelModules = [ "ehci_pci" "ahci" "mpt3sas" "isci" "xhci_pci" "firewire_ohci" "usbhid" "sd_mod" ];
  boot.kernelModules = [ "kvm-intel" ];
  boot.extraModulePackages = [ ];
```

Can you still reproduce it after generating a new hardware-configuration? (**Caution!** It will overwrite your /etc/nixos/hardware-configuration.nix. You shouldn't do any manual edit there!)

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.56, NixOS, 18.03.132921.6115f477703 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.03"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
