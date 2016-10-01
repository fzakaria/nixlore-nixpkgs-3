From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install NixOS because ext2 is being detected as ext4
Date: Sat, 01 Oct 2016 09:56:19 +0000
Message-ID: <19100.c250903912@nixpkgs.nixlore.dev>
In-Reply-To: <19100@nixpkgs.nixlore.dev>
References: <19100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19100#issuecomment-250903912
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here you go:
```
git grep grub-install
nixos/modules/system/boot/loader/grub/grub.nix:          Whether to invoke <literal>grub-install</literal> with
nixos/modules/system/boot/loader/grub/install-grub.pl:            system("$grub/sbin/grub-install", "--recheck", "--root-directory=$tmpDir", Cwd::abs_path($dev)) == 0
nixos/modules/system/boot/loader/grub/install-grub.pl:            system("$grub/sbin/grub-install", "--recheck", "--root-directory=$tmpDir", "--target=$grubTarget", Cwd::abs_path($dev)) == 0
nixos/modules/system/boot/loader/grub/install-grub.pl:    my @command = ("$grubEfi/sbin/grub-install", "--recheck", "--target=$grubTargetEfi", "--boot-directory=$bootPath", "--efi-directory=$efiSysMountPoint");
```
