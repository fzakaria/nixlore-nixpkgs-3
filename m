From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_rpi: add support for 64-bit Raspberry Pi 3
Date: Fri, 21 Sep 2018 19:40:15 +0000
Message-ID: <46653.c423649724@nixpkgs.nixlore.dev>
In-Reply-To: <46653@nixpkgs.nixlore.dev>
References: <46653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46653#issuecomment-423649724
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mogorman I don't know much about the hat spec, but it looks like the firmware/bootloader downloads a device tree overlay from the hat. By default, NixOS uses U-Boot as a intermediate bootloader between the standard RPi bootloader and the kernel. U-Boot does not pass device tree overlays from the RPi bootloader to the kernel, which is probably why your device is not detected (this also means `dtoverlay` options in `config.txt` have no effect).

You can switch to using just the RPi bootloader w/o U-Boot, by adding `boot.loader.raspberryPi.enable = true` to your config, and removing `boot.loader.generic-extlinux-compatible.enable = true`. Note that this will cause you to lose the generation selection menu, so if you ever break your configuration, you will have to manually modify your boot partition to boot an older generation (the files are there, there is just no way to automatically boot them).
