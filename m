From: "caadar" <caadar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: On unstable channel GRUB failed with ZFS root/boot
Date: Tue, 25 Jun 2019 09:10:58 +0000
Message-ID: <63765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63765
X-GitHub-Login: caadar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

GRUB can't boot system on ZFS root/boot partitions when on unstable channel.

Boot info on console:

```GRUB loading…
Welcome to GRUB!

Attempting to decript master key…
Enter passphrase for hd0,gpt3 (.....):
Slot 0 opened
error: symbol 'grub_file_filters' not found.
Entering rescue mode…
grub rescue>
```

### Steps to reproduce
`````
$ sudo nix-channel --list
nixos https://nixos.org/channels/nixos-unstable
$ sudo nixos-rebuild switch --update
...
updating GRUB menu...
...
Installing for i386-pc platform.
You have a memory leak (not released memory pool):
[0xebb8b0] dtree
Internal error: Unreleased memory pool(s) found.
...
Installation finished. No error reported.
Warning: the new NixOS configuration has an init that is incompatible
with the current configuration.
The new configuration won't take effect until you reboot the system.
warning: error(s) occurred while switching to the new configuration
`````

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
`````
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/sy0n5vqn2l16hb3w0yjxkixbfdmsvabk-bash-interactive-4.4-p23-dev
copying path '/nix/store/sy0n5vqn2l16hb3w0yjxkixbfdmsvabk-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.47, NixOS, 19.03.172783.a0b7a7913c4 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(scr): `""`
 - channels(root): `"nixos-19.09pre183392.83ba5afcc96"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
`````

Some relevant settings:
```
boot.loader.grub.enable = true;
boot.loader.grub.version = 2;
boot.loader.grub.enableCryptodisk = true;
boot.loader.grub.copyKernels = true;
boot.supportedFilesystems = [ "zfs" ];
boot.zfs.enableUnstable = false;
boot.zfs.forceImportAll = false;
boot.zfs.forceImportRoot = false;
```
EFI not used.

ZFS version: stable or unstable
GRUB: 2.02 (works), 2.04-rc1 (seems doesn't work)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63765
