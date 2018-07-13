From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS is unable to boot when a disk fails to mount
Date: Fri, 13 Jul 2018 21:11:33 +0000
Message-ID: <32588.c404955225@nixpkgs.nixlore.dev>
In-Reply-To: <32588@nixpkgs.nixlore.dev>
References: <32588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32588#issuecomment-404955225
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried adding "usbhid", "ahci", "sata_nv" to kernelModules, didn't work. Also tried moving everything to kernelModules:   `boot.kernelModules = [ "kvm-amd" "ahci" "usbhid" "sata_nv" "ohci_pci" "ehci_pci" "pata_amd" "usb_storage" "sd_mod" ];
`. None worked.

I accidentally deleted the broken generation, but if I'm interpreting the logs correctly, kernel version 4.9.81 was ok and 4.14.48 fails.
