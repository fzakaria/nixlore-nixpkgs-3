From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /boot/config.txt related questions for Raspberry Pi
Date: Thu, 17 Oct 2019 05:09:33 +0000
Message-ID: <67792.c543004792@nixpkgs.nixlore.dev>
In-Reply-To: <67792@nixpkgs.nixlore.dev>
References: <67792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67792#issuecomment-543004792
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 2. The mainline kernel includes device-tree files for the raspberry pi. The rpi kernel includes device-tree files and also overlays for popular attachment hardware. Unfortunately, the overlays don't work with the mainline device-tree files, and the rpi device-tree files don't work with the mainline kernel. So if you want to use overlays, you probably need `linuxPackages_rpi`.

I guess this is due to https://github.com/raspberrypi/firmware/issues/550 which was open back when I've opened this issue. It surprised me to see @domenkozar commented there as well, I guess I'll track https://github.com/NixOS/nixpkgs/issues/53124 in the meantime and hopefully get a clearer understanding on the status of this..

BTW, does [NixOS' aarch64 image](https://hydra.nixos.org/job/nixos/release-19.09/nixos.sd_image.aarch64-linux) release supposed to support this hardware features? Or should I build for my self an ARMv7I image?

> [ ... ]
> 
> U-boot only does step 1 and 4. Like I said above it could be configured to the rest, but I think the following solution is better. 
> [ ... ]
> Currently, in `19.09`, we use the `dtc` tool to apply the configured overlays, but this has a few limitations I mentioned in my previous comment. The PR adds two things:
> 
>  1. Option to use dtmerge tool instead of dtc for applying overlays to a device tree
>  2. Option to set overlay parameters when using dtmerge

I see now... This is certainly the Nix way of doing applying such changes to the system. But I'm still somewhat confused.

> 1. You should see changes to `config.txt` when you edit `boot.loader.raspberryPi.firmwareConfig`. Do you have `boot.loader.raspberryPi.enable` and/or `boot.loader.raspberryPi.uboot.enable` set?

I don't have an updated SD card with NixOS set up in it at the moment, but back then with 19.03 I haven't seen any changes in `config.txt` and I've had `boot.loader.raspberryPi.enable` and `boot.loader.raspberryPi.uboot.enable` set to `true`. @craigem though, has confirmed that `config.txt` isn't changing when doing now as well.

> > I've tried setting `boot.loader.raspberryPi.uboot.enable` to false (although it's supposed to be the default value) and `nixos-rebuild switch` but it had no effect.

> I'm not sure why this isn't having an effect.

> > Assuming device tree overlays are indeed supported by U-boot, do I just need to get these `.dtb` files and put them in `/boot/overlays/` and it will just work? Could / should there be a better way to do that in a more pragmatic way?

> Nope, u-boot doesn't know how to read config.txt, so it won't just work I'm afraid. If you switch to the raspberry pi loader then it should work, but I have only used u-boot so can't confirm this.

Oh right so _U-Boot in NixOS_ doesn't read `config.txt`, but I'm still supposed to see changes to it if I have `boot.loader.raspberryPi.enable` and `boot.loader.raspberryPi.uboot.enable` set? Seems **contradicting / misleading / confusing**...

Perhaps Nixpkgs should raise an error if any of these contradicting options are in use? I'm not sure precisely what are the contradictions but I strongly feel there are. I think putting everything in `configuration.nix` should be the ultimate goal / the ultimate Nix way of changing configuration, but I expect to see _certain changes_ _somewhere_, when I edit it and rebuild my system. 

If Nixpkgs' kernel / NixOS modules haven't _yet_ reached the ultimate goal of having it all configured in `configuration.nix`, I think we should in the meantime advice users to use `config.txt` and have a bootloader / make U-Boot read it - as upstream intended and as other distributions do..
