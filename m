From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GC Warning: Bad initial heap size 100000 - ignoring it.
Date: Wed, 11 Jul 2018 10:05:10 +0000
Message-ID: <43339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43339
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I got the warning multiple times when installing NixOS from `nixos-minimal-18.09pre145524.2a8a5533d18-x86_64-linux.iso`.

### Steps to reproduce

```
[root@nixos:~]# nix-channel --update
unpacking channels...
GC Warning: Bad initial heap size 100000 - ignoring it.
created 2 symlinks in user environment

[root@nixos:~]# nixos-install
building the configuration in /mnt/etc/nixos/configuration.nix...
GC Warning: Bad initial heap size 100000 - ignoring it.
[166 built, 377 copied (1244.9 MiB), 8.7 MiB DL]
GC Warning: Bad initial heap size 100000 - ignoring it.
copying channel...
GC Warning: Bad initial heap size 100000 - ignoring it.
installing the boot loader...
setting up /etc...
Initializing machine ID from random generator.
updating GRUB 2 menu...
installing the GRUB 2 boot loader on /dev/sda...
Installing for i386-pc platform.
Installation finished. No error reported.
setting up /etc...
setting root password...
New password: 
Retype new password: 
passwd: password updated successfully
installation finished!
```

## Technical details

[root@nixos:~]# nix-shell -p nix-info --run "nix-info -m"
GC Warning: Bad initial heap size 100000 - ignoring it.
GC Warning: Bad initial heap size 100000 - ignoring it.
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.53, NixOS, 18.09pre145524.2a8a5533d18 (Jellyfish)`
 - multi-user?: `no`
 - sandbox: `yes`
GC Warning: Bad initial heap size 100000 - ignoring it.
 - version: `nix-env (Nix) 2.0.4`
GC Warning: Bad initial heap size 100000 - ignoring it.
 - channels(root): `"nixos-18.09pre145524.2a8a5533d18"`
GC Warning: Bad initial heap size 100000 - ignoring it.
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43339
