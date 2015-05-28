From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: grub install in /dev/disk/by-id/ gives error
Date: Thu, 28 May 2015 01:41:45 +0000
Message-ID: <8030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8030
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I build with:

```
boot.loader.grub.device = "/dev/disk/by-id/${diskID}";
```

I get:

```
installing the GRUB 2 boot loader on /dev/disk/by-id/usb-USB2.0_CardReader_SD_606569746801-0:0...
Installing for i386-pc platform.
/nix/store/xmr10limshywjl81bbp8jcyd8fjrfbca-grub-2.02-git-2015-04-24/sbin/grub-install: error: cannot find a GRUB drive for /dev/disk/by-id/usb-USB2.0_CardReader_SD_606569746801-0:0.  Check your device.map.
/nix/store/sv3wfwpwiwqpspkl8kyp2qjzg5yf943h-install-grub.pl: installation of GRUB on /dev/disk/by-id/usb-USB2.0_CardReader_SD_606569746801-0:0 failed
warning: error(s) occured while switching to the new configuration
```

The install seems to go fine, but it's pretty unnerving.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8030
