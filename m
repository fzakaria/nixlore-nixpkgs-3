From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub: Do not check for duplicated devices in mirroredBoots on UEFI
Date: Sun, 18 Sep 2016 12:42:51 +0000
Message-ID: <18625.c247845554@nixpkgs.nixlore.dev>
In-Reply-To: <18625@nixpkgs.nixlore.dev>
References: <18625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18625#issuecomment-247845554
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the configuration that you have:

```
boot.loader.grub = {
  enable = true;
  version = 2;
  zfsSupport = true;
  efiSupport = true;
  mirroredBoots = [
    { devices = [ "nodev" ]; path = "/boot1"; efiSysMountPoint = "/boot1"; }
    { devices = [ "nodev" ]; path = "/boot2"; efiSysMountPoint = "/boot2"; }
    { devices = [ "nodev" ]; path = "/boot3"; efiSysMountPoint = "/boot3"; }
  ];
};

boot.loader.efi.canTouchEfiVariables = true;
```

Do you have another partition (other than the ESP) that is holding the kernel and initramfs? Or is the kernel + initramfs in ESP?

In my gummiboot system, I have both kernel + initramfs in ESP. The point being is that even if my bootloader configuration doesn't change, my actual ESP checksum can change if NixOS updates my kernel+initramfs (such as adding new drivers like ZFS driver for root mounting during stage-2 booting). Furthermore my LUKS backup keys are in the ESP too. All of these can contribute to mutability on the ESP that needs to be addressed beyond just having grub check parameters and regenerate ESPs.
