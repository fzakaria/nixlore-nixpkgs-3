From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /boot/config.txt related questions for Raspberry Pi
Date: Tue, 15 Oct 2019 18:36:23 +0000
Message-ID: <67792.c542347947@nixpkgs.nixlore.dev>
In-Reply-To: <67792@nixpkgs.nixlore.dev>
References: <67792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67792#issuecomment-542347947
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been working on this recently, and added a NixOS module to build a complete device-tree including any overlays specified. On `19.09`, you can do options like the following:

```
hardware.deviceTree = {
  enable = true;
  base = pkgs.deviceTree.raspberryPiDtbs;
  overlays = [ "${pkgs.deviceTree.raspberryPiOverlays}/w1-gpio.dtbo" ];
};
```

I think you also need to use `boot.kernelPackages = linuxPackages_rpi`, as the mainline kernel is not compatible with the RPi foundation device tree files, and the overlays are not compatible with the mainline device tree files.

There is still ongoing work in #67989 to add more advanced overlay configuration, as the current version does not support parameters for the overlay, and some overlays don't apply with the `dtc` compiler, but require the `dtmerge` tool from the RPi foundation.

Let me know if there's anything you're missing!
