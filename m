From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/systemd-initrd: key sharing for encryption services
Date: Sun, 03 Dec 2017 16:49:17 +0000
Message-ID: <32279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32279
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Since systemd version 233 each system service gets their own kernel keyring. This prevents disk decryption in cryptsetup, ecryptfs and bcachefs from sharing the keys with other services/instances that need them, making the volumes unmountable.
(A `bcachefs ([GUID]): error requesting encryption key` message is added to the kernel message buffer when attempting to do so.)
In version 235 (which we would need to update to) this is fixed by making available a new setting 'KeyringMode' for unit files, which can be set to 'shared' to achieve the previous behavior. A fix for cryptsetup is already included in systemd's cryptsetup-generator. Now it needs to be added to the other filesystems in order to restore proper decryption functionality.
Unfortunately my expertise with systemd is practically nil, so I could use some help - first of all I was not able to determine where or if the unit files for these two are actually generated.

Relevant:
[Arch Linux discussion](https://lists.archlinux.org/pipermail/arch-dev-public/2017-September/028982.html)
[the KeyringMode change](https://github.com/systemd/systemd/pull/6832)
[the cryptsetup-generator change](https://github.com/poettering/systemd/commit/0b1f68ac8731bdc6d092aa41c6d3d6c130f22248)

### Steps to reproduce
1.  add `boot.supportedFilesystems = [ "bcachefs" ];` to configuration.nix and nixos-rebuild
2.  create new encrypted bcachefs volume with `bcachefs format --encrypted /dev/sdXX`
3.  enter a passphrase twice
4.  unlock the volume with `bcachefs unlock /dev/sdXX`
5.  enter the passphrase given earlier
6.  attempt to mount with `mount -t bcachefs /dev/sdXX /mnt`


## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.11.0, NixOS, 18.03pre121094.9c048f4fb6 (Impala)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-18.03pre121094.9c048f4fb6"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32279
