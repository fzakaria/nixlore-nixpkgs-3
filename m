From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot customization for DSDT patch
Date: Tue, 03 Apr 2018 14:22:17 +0000
Message-ID: <38352.c378267506@nixpkgs.nixlore.dev>
In-Reply-To: <38352@nixpkgs.nixlore.dev>
References: <38352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38352#issuecomment-378267506
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I understand correctly, you need some file to be available under the location `/kernel/firmware/acpi/dsdt.aml` in the initramfs. You can achieve this as follows:
* with [`boot.initrd.prepend`](https://nixos.org/nixos/options.html#initrd+prepend): untested, but I think 
```
boot.initrd.prepend = [ ./myextrainitrd ];
```
should be enough: https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/kernel/make-initrd.sh#L39
* the current systemd boot module does not support an extra initrd but grub does: [`boot.loader.grub.extraInitrd`](https://nixos.org/nixos/options.html#extrainitrd)
