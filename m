From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS is unable to boot when a disk fails to mount
Date: Fri, 16 Mar 2018 12:17:54 +0000
Message-ID: <32588.c373696354@nixpkgs.nixlore.dev>
In-Reply-To: <32588@nixpkgs.nixlore.dev>
References: <32588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32588#issuecomment-373696354
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if you have a new-ish system, you probably just need to add `"ahci"` to `boot.initrd.kernelModules`. Also feel free to remove at least `"ohci_pci" "ehci_pci" "usb_storage" "sd_mod"`. those are usually inserted by the install-usb-stick to be able to boot from usb. except if you boot from a usb-device of course.

i'd try with `boot.initrd.kernelModules = [ "ahci" "usbhid" ]` and if it fails one or both of `"pata_amd" "sata_nv"` added. (without `postDeviceCommands` or `rootdelay`/`rootwait` set)

since you're on nixos, you can try all combinations pretty fast anyway ;)
