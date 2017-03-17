From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.loader.grub.useOSProber doesn't seem to work.
Date: Fri, 17 Mar 2017 17:00:41 +0000
Message-ID: <23958.c287412171@nixpkgs.nixlore.dev>
In-Reply-To: <23958@nixpkgs.nixlore.dev>
References: <23958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23958#issuecomment-287412171
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe something along the lines of https://github.com/pbogdan/nixpkgs/commit/ad06cfceaf8748a74f3afb12773461a5b58f8b37 would be needed to make it work with both "plain" and EFI versions. Can't test against "plain" version but it works as expected on my EFI system:

```
$ sudo nixos-rebuild switch                                      
building Nix...
building the system configuration...
updating GRUB 2 menu...
lsblk: /dev/mapper/no*[0-9]: not a block device
lsblk: /dev/mapper/raid*[0-9]: not a block device
lsblk: /dev/mapper/disks*[0-9]: not a block device
Found Debian GNU/Linux 9 (stretch) on /dev/sda3
Found Windows Boot Manager on /dev/sda7@/EFI/Microsoft/Boot/bootmgfw.efi
activating the configuration...
setting up /etc...
setting up tmpfiles
the following new units were started: systemd-vconsole-setup.service
$ sudo grep -c Debian /boot/grub/grub.cfg
15
$ sudo grep -c Windows /boot/grub/grub.cfg
1
```
