From: "lloeki" <lloeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 B+ doesn't boot on kernel 5.4.23
Date: Sun, 28 Jun 2020 07:41:43 +0000
Message-ID: <82455.c650712244@nixpkgs.nixlore.dev>
In-Reply-To: <82455@nixpkgs.nixlore.dev>
References: <82455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82455#issuecomment-650712244
X-GitHub-Login: lloeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried a shot [at this one](https://github.com/raspberrypi/linux/issues/3046#issuecomment-549117016) and HDMI spawned to life.

For an immediate fix, here's what I did. Use at your own risk.

```
curl -L -O https://github.com/raspberrypi/linux/files/3801365/bcm2837-rpi-3-b.dtb.zip
echo '660e6bc6bb652257f969db60d048670a34456ebf78ba4d76ed6c6daeacea8614  bcm2837-rpi-3-b.dtb.zip' | sha256sum --check
unzip bcm2837-rpi-3-b.dtb.zip
cat /boot/extlinux/extlinux.conf | grep -A5 'LABEL nixos-default' | grep FDTDIR | awk '{ print $2 }'
ls /boot/extlinux/$(cat /boot/extlinux/extlinux.conf | grep -A5 'LABEL nixos-default' | grep FDTDIR | awk '{ print $2 }')/broadcom/bcm2837-rpi-3-b.dtb
cat bcm2837-rpi-3-b.dtb > /boot/extlinux/$(cat /boot/extlinux/extlinux.conf | grep -A5 'LABEL nixos-default' | grep FDTDIR | awk '{ print $2 }')/broadcom/bcm2837-rpi-3-b.dtb 
```

The upstream fix was to revert a change that uses in-tree power management instead of the firmware one:

https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git/commit/?h=next-20200402&id=e7b7daeb48e0bf5d8412d77f11069750ee7032bb

There is another (unrelated) issue with X hanging (I don't use X):

https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git/commit/?h=next-20200504&id=b1e7396a1d0e6af6806337fdaaa44098d6b3343c
