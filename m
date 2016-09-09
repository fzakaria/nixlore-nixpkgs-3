From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linux 4.7.3 keyboard not working
Date: Fri, 09 Sep 2016 07:41:07 +0000
Message-ID: <18451.c245842473@nixpkgs.nixlore.dev>
In-Reply-To: <18451@nixpkgs.nixlore.dev>
References: <18451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18451#issuecomment-245842473
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue with kernel 4.4.20 (lts). I can no longer enter my cryptsetup password.
The reason is that i8042 is no longer integrated in initramfs, I suppose because of:
[Input: i8042 - break load dependency between atkbd/psmouse and i8042](https://cdn.kernel.org/pub/linux/kernel/v4.x/ChangeLog-4.4.20)

Update: To fix this issue I had to add it to `boot.initrd.availableKernelModules`

``` diff
- boot.initrd.availableKernelModules = [ "xhci_pci" "ehci_pci" "ahci" "usb_storage" "sd_mod" "rtsx_pci_sdmmc" ];
+ boot.initrd.availableKernelModules = [ "xhci_pci" "ehci_pci" "ahci" "usb_storage" "sd_mod" "rtsx_pci_sdmmc" "i8042" ];
```
