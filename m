From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS is unable to boot when a disk fails to mount
Date: Mon, 30 Jul 2018 14:51:54 +0000
Message-ID: <32588.c408891256@nixpkgs.nixlore.dev>
In-Reply-To: <32588@nixpkgs.nixlore.dev>
References: <32588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32588#issuecomment-408891256
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, didn't notice. This config worked now:

```
  boot.kernelModules = [ "kvm-amd" "ahci" "usbhid" "sata_nv" "ohci_pci" "ehci_pci" "pata_amd" "usb_storage" "sd_mod" ];
  boot.initrd.kernelModules = [ "ahci" "usbhid" "sata_nv" "pata_amd" "ohci_pci" "ehci_pci" ];
```

Both "ohci_pci" and "ehci_pci" were needed. Thanks for the fix.
