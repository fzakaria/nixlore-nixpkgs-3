From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Installing ZFS on the initial boot
Date: Sun, 29 Jun 2014 08:20:35 +0000
Message-ID: <3125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3125
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most of the instructions for installing ZFS assume you already have installed NixOS properly via `nixos-install`.

But I've downloaded the minimal 64bit ISO. I want to install ZFS immediately. So I go into `/etc/nixos/configuration.nix`, which currently only has:
```
{ config, pkgs, ... }

{
    import [ <nixos/modules/installer/cd-dvd/installation-cd-minimal,nix> ];
}
```
And then I add:
```
boot.supportedFilesystems = ["zfs"];
```
to it.

Then try `nixos-rebuild switch`.

It then goes off and installs ZFS, but then it meets some errors about trying to start ZFS, which doesn't work.

What's the best way to install ZFS directly without going through and creating ext4 such as the instructions that are on the NixOS manual? Maybe a way to add the ZFS kernel module but without trying to run it or anything.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3125
