From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /boot/config.txt related questions for Raspberry Pi
Date: Tue, 15 Oct 2019 21:01:34 +0000
Message-ID: <67792.c542403125@nixpkgs.nixlore.dev>
In-Reply-To: <67792@nixpkgs.nixlore.dev>
References: <67792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67792#issuecomment-542403125
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To answer your specific questions:

1. You should see changes to `config.txt` when you edit `boot.loader.raspberryPi.firmwareConfig`. Do you have `boot.loader.raspberryPi.enable` and/or `boot.loader.raspberryPi.uboot.enable` set?

2. The mainline kernel includes device-tree files for the raspberry pi. The rpi kernel includes device-tree files and also overlays for popular attachment hardware. Unfortunately, the overlays don't work with the mainline device-tree files, and the rpi device-tree files don't work with the mainline kernel. So if you want to use overlays, you probably need `linuxPackages_rpi`.

3. Answers to your individual parts.
    - The NixOS module that builds /boot does not copy overlays
    - U-boot does support overlays, but NixOS doesn't have a convenient way to configure loading them. Its possible to do manually, but [a bit fiddly](https://irq5.io/2018/07/24/boot-time-device-tree-overlays-with-u-boot/). I initially worked on this, but think I've found a better solution since (see below).
    - I'm not sure why this isn't having an effect.
    - Nope, u-boot doesn't know how to read `config.txt`, so it won't just work I'm afraid. If you switch to the raspberry pi loader then it should work, but I have only used u-boot so can't confirm this.

The Raspbian boot process handles overlays as follows:
1. Load base `.dtb`
2. Get list of overlays from `config.txt`
3. Apply those overlays at boot-time to construct an in-memory device tree
4. Pass the in-memory device tree to the kernel

U-boot only does step 1 and 4. Like I said above it could be configured to the rest, but I think the following solution is better. What the `hardware.deviceTree` configuration does is to assemble at build-time a `.dtb` that already contains all the overlays you specified. So at boot time, the loader gets the `.dtb` as usual and doesn't have to worry about any overlays, because they have already been applied. This has the advantage that if your overlay doesn't apply cleanly to the `.dtb` you'll find out at build-time instead of getting a non-booting pi.

Currently, in `19.09`, we use the `dtc` tool to apply the configured overlays, but this has a few limitations I mentioned in my previous comment. The PR adds two things:
- Option to use `dtmerge` tool instead of `dtc` for applying overlays to a device tree
- Option to set overlay parameters when using `dtmerge`
