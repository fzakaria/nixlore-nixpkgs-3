From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sign bootloader to make it compatible with UEFI secure boot?
Date: Sat, 18 Mar 2023 05:48:47 +0000
Message-ID: <42127.c1474732008@nixpkgs.nixlore.dev>
In-Reply-To: <42127@nixpkgs.nixlore.dev>
References: <42127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42127#issuecomment-1474732008
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just a hint: Would this project also be feasible to integrate with NixOs? Looks like it had secure boot available for ZFS
> 
> https://github.com/zbm-dev/zfsbootmenu

I also want to mention ZFSBootMenu. It is a unique approach that decrypts the filesystem at the boot loader stage so you can put the kernel and initrd encrypted in / alongside with the system. In this approach you don't have to sign kernel and initrd every time they update. However there are some drawbacks:

- ZFSBootMenu doesn't have a file where you can specify the kernel cmdline for each boot entry (`init=` is needed for NixOS).
- ZFSBootMenu doesn't support TPM2. An attacker may just hook a CH341a to your BIOS ROM chip and turn off secure boot.
