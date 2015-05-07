From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ARM changes for the Jetson TK1 (and other multiplatform boards)
Date: Thu, 07 May 2015 10:19:21 +0000
Message-ID: <7740.c99804720@nixpkgs.nixlore.dev>
In-Reply-To: <7740@nixpkgs.nixlore.dev>
References: <7740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7740#issuecomment-99804720
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is my boot script generator in its current form: https://github.com/dezgeg/nixpkgs/commit/296a8f7d09b3579fc138901ca764764be74e3ca6

It copies the kernels, initrds and DTBs (currently every available DTB) to `/boot/kernels`, generates an `/boot/extlinux/extlinux.conf` of this form, directly suitable for U-Boot:

```
TIMEOUT 50

LABEL NixOS - Default (2015-06-07 13:01 - 15.05.git.d9e5a9dM)
  LINUX ../kernels/5dc9l85nvk0d3k6q622r2jm5jcch8801-linux-4.0.1-zImage
  INITRD ../kernels/kjdwl13fcjklmfz555r0vgnfgnr6a0cs-initrd-initrd
  FDTDIR ../kernels/5dc9l85nvk0d3k6q622r2jm5jcch8801-linux-4.0.1-dtbs
  APPEND systemConfig=/nix/store/q6qig44lc8a8x13xrpngxpsvajkkakc5-nixos-15.05.git.d9e5a9dM init=/nix/store/q6qig44lc8a8x13xrpngxpsvajkkakc5-nixos-15.05.git.d9e5a9dM/init loglevel=4 console=ttyS0,115200n8

LABEL NixOS - Configuration 2 (2015-06-07 13:01 - 15.05.git.d9e5a9dM)
  LINUX ../kernels/5dc9l85nvk0d3k6q622r2jm5jcch8801-linux-4.0.1-zImage
  INITRD ../kernels/kjdwl13fcjklmfz555r0vgnfgnr6a0cs-initrd-initrd
  FDTDIR ../kernels/5dc9l85nvk0d3k6q622r2jm5jcch8801-linux-4.0.1-dtbs
  APPEND systemConfig=/nix/store/q6qig44lc8a8x13xrpngxpsvajkkakc5-nixos-15.05.git.d9e5a9dM init=/nix/store/q6qig44lc8a8x13xrpngxpsvajkkakc5-nixos-15.05.git.d9e5a9dM/init loglevel=4 console=ttyS0,115200n8

LABEL NixOS - Configuration 1 (2015-06-07 12:51 - 15.05.git.d9e5a9dM)
  LINUX ../kernels/5dc9l85nvk0d3k6q622r2jm5jcch8801-linux-4.0.1-zImage
  INITRD ../kernels/kjdwl13fcjklmfz555r0vgnfgnr6a0cs-initrd-initrd
  FDTDIR ../kernels/5dc9l85nvk0d3k6q622r2jm5jcch8801-linux-4.0.1-dtbs
  APPEND systemConfig=/nix/store/i2ffqp1d0ip326yi2khgfl6fddzpww9i-nixos-15.05.git.d9e5a9dM init=/nix/store/i2ffqp1d0ip326yi2khgfl6fddzpww9i-nixos-15.05.git.d9e5a9dM/init loglevel=4 console=ttyS0,115200n8
```

I believe the `extlinux.conf` format is what upstream U-Boot is in progress of migrating to for cross-distro booting (here's the documentation: http://git.denx.de/?p=u-boot.git;a=blob;f=doc/README.distro;hb=refs/heads/master ). At least my U-Boot for Jetson can boot that out-of-the-box, and I believe the same is for at least RPi2 and Beaglebone.
