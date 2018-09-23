From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_rpi: add support for 64-bit Raspberry Pi 3
Date: Sun, 23 Sep 2018 20:08:10 +0000
Message-ID: <46653.c423844170@nixpkgs.nixlore.dev>
In-Reply-To: <46653@nixpkgs.nixlore.dev>
References: <46653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46653#issuecomment-423844170
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mogorman Wait, are you using a Raspberry Pi 3? I assumed you were using a Zero because I didn't realize the clusterhat used a used a full sized Pi as well, but then I looked back at your config and saw that you had `boot.loader.raspberryPi.version = 3` (of course I should have realized because you were asking about it on this PR).

In that case, your problem is probably that the RPi bootloader doesn't currently work out of the box with the RPi 3 in 64 bit mode in NixOS. By default it will look for a file named `kernel8.img` to boot in 64 bit mode, but NixOS installs the kernel to `kernel7.img`. I have a [branch that fixes this](https://github.com/lopsided98/nixpkgs/tree/raspberrypi-bootloader-config), as well as another issue I forgot about with the different device tree location of the 64 bit kernel. Note that you still need the `initramfs` line.
