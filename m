From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot install NixOS on btrfs encrypted root
Date: Sat, 28 May 2016 18:35:10 +0000
Message-ID: <15786.c222323037@nixpkgs.nixlore.dev>
In-Reply-To: <15786@nixpkgs.nixlore.dev>
References: <15786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15786#issuecomment-222323037
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your steps to setup a encrypted btrfs seem correct to me. Did you maybe miss to the the following option?

```
  boot.initrd.supportedFilesystems = [ "btrfs" ];
```

By the way, you can also drop the extra boot partition and use a small (~4MB) BIOS boot partition (only GPT) if you enable cryptodisk support in with with `boot.loader.grub.enableCryptodisk`. Grub will place modules to access the root filesystem (like luks & btrfs) in the BIOS boot partition. At boot, grub will ask you to unlock your luks partition to load `grub.cfg`, the kernel and the initrd. When the kernel has finished initializing and runs the initrd, you will be prompted for you passphrase again because you have to unlock the luks partition for the kernel.

This way nobody can mess with your kernel or initrd but only with the bootloader which tends to be more complex at the expense of having to enable the luks passphrase twice at boot. :smile:
