From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 Support
Date: Wed, 06 Feb 2019 23:33:33 +0000
Message-ID: <22014.c461230952@nixpkgs.nixlore.dev>
In-Reply-To: <22014@nixpkgs.nixlore.dev>
References: <22014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22014#issuecomment-461230952
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@erobl maybe it does, but I wouldn't know for sure. Let's start with a simple question: do you have the [Raspberry Pi **3** A+](https://www.raspberrypi.org/products/raspberry-pi-3-model-a-plus/)? (There is the [Raspberry Pi 1 A+](https://www.raspberrypi.org/products/raspberry-pi-1-model-a-plus/) too.) And another question, which image have you been using? The older images hosted by dezgeg are currently a bit out of date, and the upstream hydra has been producing images for the [current stable (18.09)](https://hydra.nixos.org/job/nixos/release-18.09-aarch64/nixos.sd_image.aarch64-linux) and [unstable](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.sd_image.aarch64-linux).

* * *

The "3-a-plus", let's call it, has no visible specific device tree for it in u-boot, but I wouldn't know for sure if it needs it;  here what I mean comes from the current master Makefile:

```
dtb-$(CONFIG_ARCH_BCM283X) += \
    bcm2835-rpi-a-plus.dtb \
    bcm2835-rpi-a.dtb \
    bcm2835-rpi-b-plus.dtb \
    bcm2835-rpi-b-rev2.dtb \
    bcm2835-rpi-b.dtb \
    bcm2836-rpi-2-b.dtb \
    bcm2837-rpi-3-b.dtb
```

Though, it doesn't seem to be building a specific device tree for the 3-b-plus either, which I think works...

Additionally, if it booted up to u-boot, it would apparently be using a `3-a-plus` device tree:

```
    [0xE] = {
        "3 Model A+",
        DTB_DIR "bcm2837-rpi-3-a-plus.dtb",
        false,
    },
```

Which would fail to load (but might still go through). The kernel currently only has rpi-3-b[-plus].dtb files for the "3" family (and the cm-3 files).

```
[samuel@bart:~]$ find /nix/store/*4.19* -iname '*bcm*pi*.dtb'
/nix/store/nzmsgxbqdn1m0wdw1vdxiy3wdb3q39sx-linux-4.19.4/dtbs/broadcom/bcm2837-rpi-3-b.dtb
/nix/store/nzmsgxbqdn1m0wdw1vdxiy3wdb3q39sx-linux-4.19.4/dtbs/broadcom/bcm2837-rpi-3-b-plus.dtb
```

So I'd say it is inconclusive (to me) until someone with the hardware can verify.
