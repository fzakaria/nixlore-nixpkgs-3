From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve device-tree overlay support
Date: Thu, 24 Sep 2020 05:20:42 +0000
Message-ID: <79370.c698118601@nixpkgs.nixlore.dev>
In-Reply-To: <79370@nixpkgs.nixlore.dev>
References: <79370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79370#issuecomment-698118601
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to use this module on a Raspberry Pi 3B to mirror the effect of a `dtparam=spi=on` (if I were on Raspbian), but I'm shooting a bit in the dark to be honest. On f0f88be1eabf2504736debb418d1f164b3228c8e with
```nix
# Unkown if needed, but read in some relevant thread that RPI overlays do not merge with mainline.
boot.kernelPackages = pkgs.linuxPackages_rpi3;

hardware.deviceTree = {
  enable = true;
  filter = "*-rpi-*.dtb";
  overlays = [{
    name = "spi";
    dtboFile = "${pkgs.device-tree_rpi.overlays}/spi0-hw-cs.dtbo";
}];
```
the image from `sd-image-aarch64.nix` builds and boots, but the build output did not contain any mention of overlay application, and I have no `/dev/spi*` files. The `dtb` file I presume is being used is `bcm2837-rpi-3-b.dtb` which contains `compatible = "raspberrypi,3-model-b\0brcm,bcm2837";` while the `dtbo` contains `compatible = "brcm,bcm2835";`. But after boot `dmesg` contains some `bcm2835` entries. Is there some minor revision mismatch only in the DT files? Is that why it didn't apply?
