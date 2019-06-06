From: "lightbulbjim" <lightbulbjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome3.gnome-disk-utility unable to find sgdisk
Date: Thu, 06 Jun 2019 01:34:12 +0000
Message-ID: <62749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62749
X-GitHub-Login: lightbulbjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`gnome3.gnome-disk-utility` is unable to add a partition due to missing `sgdisk` utility.

![disks-error](https://user-images.githubusercontent.com/4312404/59000332-587da780-884d-11e9-8e57-5d2fccd7d596.png)

### Steps to reproduce

Attempt to create new luks-encrypted ext4 partition in `gnome-disks`.

## Technical details

This looks to be similar to #34999, however I'm not able to find any reference to `sgdisk` in the source of either gnome-disk-utility or udisks. So I'm not sure what is actually looking for the `sgdisk` command.

I've also tried adding `gptfdisk` (the Nix derivation that includes `sgdisk`) to the `buildInputs` of both `gnome3.gnome-disk-utility` and `udisks2`, but it doesn't fix the error.

System info:
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.47, NixOS, 19.09.git.ae71c13 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(chris): `"nixos-19.09pre181629.ae71c13a92f"`
 - channels(root): `"nixos-19.09pre181629.ae71c13a92f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62749
