From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_stage-1.nix_/_mktemp:_failed_to_create_directory_via_templa?= =?utf-8?q?te_=E2=80=98initrd-secrets.XXXXXXXXXX=E2=80=99:_Read-only_file_?= =?utf-8?q?system?=
Date: Wed, 01 Sep 2021 22:42:42 +0000
Message-ID: <73404.c910851015@nixpkgs.nixlore.dev>
In-Reply-To: <73404@nixpkgs.nixlore.dev>
References: <73404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73404#issuecomment-910851015
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strange, I'm getting this behavior:

nixos-install -I nixpkgs=/mnt/root/nixpkgs # git checkout 8d8a28b47b7c
```
building the configuration in /mnt/etc/nixos/configuration.nix...
these derivations will be built:
  /nix/store/rf22095jyf7qbri0w56msw1z915hag3v-append-initrd-secrets.drv
  /nix/store/211h9sqlisr18v8l7f9w1jxq0hkl60lj-nixos-system-instance-aarch64-nixos-21.11pre-git.drv
building '/nix/store/rf22095jyf7qbri0w56msw1z915hag3v-append-initrd-secrets.drv'...
building '/nix/store/211h9sqlisr18v8l7f9w1jxq0hkl60lj-nixos-system-instance-aarch64-nixos-21.11pre-git.drv'...
/nix/store/f18wv96f7vrkv0md5mf1zq3qwrgzh7an-nixos-system-instance-aarch64-nixos-21.11pre-git
copying channel...
installing the boot loader...
setting up /etc...
/etc/tmpfiles.d/journal-nocow.conf:26: Failed to resolve specifier: uninitialized /etc detected, skipping
All rules containing unresolvable specifiers will be skipped.
updating GRUB 2 menu...
mktemp: failed to create directory via template ‘/mnt/tmp.DiGCku8IJk/initrd-secrets.XXXXXXXXXX’: No such file or directory
failed to create initrd secrets: No such file or directory
```

With reverted #73780 the installation works (i.e. changing following in /mnt/root/nixpkgs/nixos/modules/system/boot/stage-1.nix and clearing /mnt/nix).
```
- tmp=$(mktemp -d ''${TMPDIR:-/tmp}/initrd-secrets.XXXXXXXXXX)
+ tmp=$(mktemp -d initrd-secrets.XXXXXXXXXX)
```

nixos-install -I nixpkgs=/mnt/root/nixpkgs
```
installing the GRUB 2 EFI boot loader into /boot...
Installing for arm64-efi platform.
/nix/store/0k0zwn7imdnvfm9i4v3k4nfrynjhm45s-grub-2.06/sbin/grub-install: warning: cannot open directory `/nix/store/0k0zwn7imdnvfm9i4v3k4nfry
njhm45s-grub-2.06/share/locale': No such file or directory.
Installation finished. No error reported.
setting up /etc...
/etc/tmpfiles.d/journal-nocow.conf:26: Failed to resolve specifier: uninitialized /etc detected, skipping
All rules containing unresolvable specifiers will be skipped.
setting up /etc...
/etc/tmpfiles.d/journal-nocow.conf:26: Failed to resolve specifier: uninitialized /etc detected, skipping
All rules containing unresolvable specifiers will be skipped.
setting root password...
New password:
Retype new password:
passwd: password updated successfully
installation finished!
```
