From: "kylescottmcgill" <kylescottmcgill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] nixos: iso-image: use syslinux bootloader for USB booting support
Date: Fri, 30 Jan 2015 01:06:57 +0000
Message-ID: <4678.c72136569@nixpkgs.nixlore.dev>
In-Reply-To: <4678@nixpkgs.nixlore.dev>
References: <4678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4678#issuecomment-72136569
X-GitHub-Login: kylescottmcgill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to modify the dd [here](https://github.com/bobvanderlinden/nixpkgs/blob/567159097e5116088f991ed3692982a8882dd6dd/nixos/modules/installer/cd-dvd/iso-image.nix#L69) to:
``` bash
dd bs=1024 count=102400 if=/dev/zero of="$out"
```
In order to compile the iso using:
``` bash
$ export NIX_PATH=$NIXREPOS
$ nix-build -A iso_graphical.x86_64-linux $NIXREPOS/nixos/release.nix
```
However, in QEMU with OVMF (uefi) booting with:
``` bash
$ qemu-system-x86_64 -enable-kvm -bios /usr/share/ovmf/ovmf_x64.bin -cdrom nixos-minimal-15.05pre56789.gfedcba-x86_64-linux.iso
```
We boot and we get to the prompt, however when this is DD'ed to a USB stick, upon boot it goes to load initrd and fails with the error

File descriptor 3 (/nix/store/M<hash>-initrd-fsinfo) leaked on lvm invocation. Parent PID 1 /nix/store/<hash>

And then it fails to load the squashfs... I will try get a photo soon

[edit]

Here is the photo:
![image1](https://cloud.githubusercontent.com/assets/245931/5970091/51603af2-a892-11e4-8d17-55fcea30a481.JPG)
