From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 Support
Date: Wed, 25 Jan 2017 14:28:59 +0000
Message-ID: <22014.c275121594@nixpkgs.nixlore.dev>
In-Reply-To: <22014@nixpkgs.nixlore.dev>
References: <22014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22014#issuecomment-275121594
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92: indeed.

@fdietze: at least for me, my Raspberry Pi 3 did not boot until I made the modifications in #21988. Note that those changes haven't been merged into the master branch yet (much less made it onto a stable release).

Apart from those changes, you will also need to disable the `generic-extlinux-compatible` boot loader, and enable the `raspberryPi` boot loader instead.

The `linuxPackages_rpi` kernel is also needed, but you already have that in your configuration.

Although I'm not completely sure, another thing which is probably needed for the Raspberry Pi 2 or 3, but is not usually mentioned anywhere, is that you need to have the following text in your `/boot/config.txt`:

```
kernel=kernel7.img
initramfs initrd
```

Although if someone could confirm whether the above point is really needed or not, that would be great.
