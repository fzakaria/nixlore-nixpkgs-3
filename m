From: "exi" <exi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unstable channel hasn't updated in 2 weeks
Date: Mon, 04 Jan 2016 00:08:01 +0000
Message-ID: <11865.c168556853@nixpkgs.nixlore.dev>
In-Reply-To: <11865@nixpkgs.nixlore.dev>
References: <11865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11865#issuecomment-168556853
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, if i run the current master firefox.nix test, it fails immediately.

If I just put a "sleep 15" in nixpkgs/nixos/modules/virtualisation/qemu-vm.nix:385 to force a random rebuild, it works sometimes.

This looks like a weird timing bug + something i cannot identify => why does it work if i force a local rebuilt?

Running the firefox test from current master without any modifications just yield this every time:

```
machine# mke2fs 1.42.13 (17-May-2015)
machine# Creating filesystem with 131072 4k blocks and 32768 inodes
machine# Filesystem UUID: d33dcb2f-c3a3-4bc9-8148-5ea90bb65da6
machine# Superblock backups stored on blocks: 
machine#    32768, 98304
machine# 
machine# Allocating group tables: done                            
machine# Writing inode tables: done                            
machine# Creating journal (4096 blocks): [    0.730133] usb 1-1: new full-speed USB device number 2 using uhci_hcd
machine# done
machine# Writing superblocks and filesystem accounting information: done
machine# 
machine# chmod: /mnt-root/tmp: No such file or directory
```

This error disappears even when i just add a "echo test" into nixpkgs/nixos/modules/virtualisation/qemu-vm.nix:385
