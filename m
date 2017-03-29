From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 Support
Date: Wed, 29 Mar 2017 16:55:02 +0000
Message-ID: <22014.c290152982@nixpkgs.nixlore.dev>
In-Reply-To: <22014@nixpkgs.nixlore.dev>
References: <22014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22014#issuecomment-290152982
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In retrospect, actually mounting the FAT partition at `/boot` was a bad idea... U-Boot can load the kernel+initrd+etc. just fine from the ext4 partition. To do that:

- `umount /boot`
- comment out the `fileSystems."/boot"` entry from `configuration.nix`
- use fdisk to remove the bootable flag from the FAT32 partition, and set it for the ext4 partition
- `nixos-rebuild switch`
