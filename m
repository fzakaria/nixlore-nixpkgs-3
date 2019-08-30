From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: /boot/config.txt related questions for Raspberry Pi
Date: Fri, 30 Aug 2019 21:01:18 +0000
Message-ID: <67792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67792
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Excuse me for not following the bug report template, this is not a bug report. I've had various questions related to Raspberry Pi specific details and I couldn't find documentation about them, even the wiki seemed outdated / wrong. [I've asked these questions at discourse](https://discourse.nixos.org/t/boot-config-txt-related-questions-for-raspbarry-pi/3650) but got no comments so I hope it's OK that I'll just use this platform in order to talk with the maintainers by mentioning them.

Anyway, here are the questions I lack answers to (I'm quoting most of it from the thread):

I'm trying to setup my Raspberry Pi 3B+ with NixOS along with [specific Raspberry Pi targeted hardware](https://allo.com/sparky/kali-reclocker.html). According to the manufacturer, I just need to add the following lines to my `/boot/config.txt`:

```
dtoverlay=allo-piano-dac-plus-pcm512x-audio,glb_mclk
```

I've successfully made sure this line works with the hardware on an Arch Linux installation.

As for the NixOS setup, I have several questions:

1. It seems `boot.loader.raspberryPi.firmwareConfig` is responsible for editing `/boot/config.txt`, yet I don't see any change in it when I change this option's value. Is it normal? Should I update it manually?
2. Do I have to worry that the kernel I use (`pkgs.linuxPackages_latest`) doesn't support this hardware? Can / should I switch to `pkgs.linuxPackages_rpi`?
3. Apparently, that hardware's manufacturer assumes I'm using a Raspberry Pi with a device tree overlays compatible Linux distribution. I'll split this question into 4:
   - On my Arch Linux SD, I can see all of the 'overlays' `.dtb` files in `/boot/overlays/` partition. Why don't they appear in the NixOS SD?
   - Should I consider *not* using uboot at all? I understand it means my system upgrades won't be atomic if there's only 1 image configured for boot at any given time. I ask because I'm not sure but it seems that (at least in the past) [device tree overlays are / were not supported with uboot](https://www.raspberrypi.org/forums/viewtopic.php?t=134018). That post is old and there seems to be [evidence](https://github.com/u-boot/u-boot/commit/e6628ad7b99b285b25147366c68a7b956e362878) ([credit](https://unix.stackexchange.com/a/309151/135796)) that it does support this feature. Maybe NixOS just doesn't take advantage of that?
   - I've tried setting `boot.loader.raspberryPi.uboot.enable` to `false` (although it's supposed to be the default value) and `nixos-rebuild switch` but it had no effect.
   - Assuming device tree overlays are indeed supported by U-boot, do I just need to get these `.dtb` files and put them in `/boot/overlays/` and it will just work? Could / should there be a better way to do that in a more pragmatic way?

[Here's a link](https://discourse.nixos.org/t/nixos-rebuild-always-fails-on-armv7l-its-not-the-xz-bug/3576/9) to some of the discussion I've had with @samueldr and @itorres on parts of these issues but it was offtopic.

According to GitHub, the following is a list of some of the contributors of [`raspbarrypi.nix`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/loader/raspberrypi/raspberrypi.nix) (those I managed to match a username on discourse as well):

- @edolstra
- @viric
- @wizeman
- @matthewbauer
- @Ericson2314
- @joachifm

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67792
