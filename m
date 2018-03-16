From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS is unable to boot when a disk fails to mount
Date: Fri, 16 Mar 2018 04:06:29 +0000
Message-ID: <32588.c373597526@nixpkgs.nixlore.dev>
In-Reply-To: <32588@nixpkgs.nixlore.dev>
References: <32588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32588#issuecomment-373597526
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change doesn't work (the modules listed came for setup generated `hardware-configuration.nix`, I didn't add or remove any module)

~~~~
  # boot.initrd.availableKernelModules = [
  boot.initrd.kernelModules = [
    "ohci_pci" "ehci_pci" "pata_amd" "sata_nv" "usb_storage" "usbhid" "sd_mod"
  ];
~~~~

I have not try `rootdelay` and `rootwait` yet. One second sleep is acceptable for me :)
