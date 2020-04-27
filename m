From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/azure-new: use local nixpkgs
Date: Mon, 27 Apr 2020 10:14:40 +0000
Message-ID: <86113.c619881660@nixpkgs.nixlore.dev>
In-Reply-To: <86113@nixpkgs.nixlore.dev>
References: <86113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86113#issuecomment-619881660
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
$ cd ./nixos/maintainers/scripts/azure-new
$ nix-build ./examples/basic/image.nix

...
updating GRUB 2 menu...
installing the GRUB 2 boot loader on /dev/sda...
Installing for i386-pc platform.
Installation finished. No error reported.
tune2fs 1.45.5 (07-Jan-2020)
Setting maximal mount count to -1
Setting interval between checks to 0 seconds
Setting time filesystem last checked to Mon Apr 27 10:15:37 2020

[    3.871350] reboot: Power down
/nix/store/bg732z5jwd6ajbkgj95svg5glh5mdkkx-azure-image

$ ls ./result
disk.vhd

$ file ./result/disk.vhd 
./result/disk.vhd: DOS/MBR boot sector
```
