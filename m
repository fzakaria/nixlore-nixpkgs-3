From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_rpi: add support for 64-bit Raspberry Pi 3
Date: Sat, 22 Sep 2018 02:12:52 +0000
Message-ID: <46653.c423709752@nixpkgs.nixlore.dev>
In-Reply-To: <46653@nixpkgs.nixlore.dev>
References: <46653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46653#issuecomment-423709752
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mogorman Remove this line:
```
boot.loader.raspberryPi.uboot.enable = true;
```
That option enables U-Boot, which also enables `generic-extlinux-compatible` behind the scenes. The difference between the the two is that `raspberryPi.uboot` installs the RPi U-Boot binary into the boot partition, while the `generic-extlinux-compatible` manages U-Boot's extlinux configuration files. `generic-extlinux-compatible` by itself is useful for boards that use U-Boot but have a different way of installing it that is not handled by NixOS.
