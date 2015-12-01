From: "aaronlevin" <aaronlevin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: File System / SSD Failures on Lenovo X250 (not kernel, not hardware)
Date: Tue, 01 Dec 2015 13:51:26 +0000
Message-ID: <11276.c160975635@nixpkgs.nixlore.dev>
In-Reply-To: <11276@nixpkgs.nixlore.dev>
References: <11276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11276#issuecomment-160975635
X-GitHub-Login: aaronlevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mbakke just to make sure I have everything correct:

in `configuration.nix` I have: `boot.kernelParams = [ "libata.force=noncqtrim" ];`
in `hardware-configuration.nix` I have:

```
  boot.initrd.availableKernelModules = [ "xhci_pci" "ehci_pci" "ahci" "usbhid" "usb_storage" ];
  boot.kernelModules = [ "kvm-intel" ];
  boot.extraModulePackages = [ ];
```

So, I'm not explicitly specifying the `libata` module needs to be loaded, though it appears in my `kernelParams`. I would assume I should have to specify it in `boot.initrd.kernelModules`?
