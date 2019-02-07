From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 Support
Date: Thu, 07 Feb 2019 14:56:22 +0000
Message-ID: <22014.c461454330@nixpkgs.nixlore.dev>
In-Reply-To: <22014@nixpkgs.nixlore.dev>
References: <22014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22014#issuecomment-461454330
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right! I had assumed incorrectly that u-boot would continue without a device tree blob to load.

```
Retrieving file: /extlinux/../nixos/66n96qy788xvq3783m4gn1gciym7nb1g-linux-4.14.98-dtbs/broadcom/bcm2837-rpi-3-a-plus.dtb
** Unable to read file /extlinux/../nixos/66n96qy788xvq3783m4gn1gciym7nb1g-linux-4.14.98-dtbs/broadcom/bcm2837-rpi-3-a-plus.dtb **
```

This is... uh... annoying. Especially since for the moment, the device trees directory is [a bit hardcoded](https://github.com/NixOS/nixpkgs/blob/2d2f10475138b7206572dc3ec288184df2be022e/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh#L78-L82). Though, once mainline adds the proper device tree, it should continue fine, or otherwise, fixing the build to allow a custom `dtbDir` and adding what you need would work too; the latter option would be needed for things like customising the device trees anyway, and might be due to be done.
