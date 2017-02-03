From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: /tmp has wrong permissions on install
Date: Fri, 03 Feb 2017 18:59:42 +0000
Message-ID: <22413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22413
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

My /tmp was set to be root writable only after install, which broke a lot of things. I assume that's because I had created the tmp folder myself as root before running nixos-install while creating a btrfs subvolume hierarchy for the install. 

https://github.com/NixOS/nixpkgs/blob/56904d7c423f2b13b37fbd29f39bbb4b52bc7824/nixos/modules/installer/tools/nixos-install.sh#L93 apparently creates, but if's already there I think the permission doesn't change

### Steps to reproduce

Run the unstable usb installer.
Format a partition as btrfs, and create subvolumes, including /tmp as root.
Finish installing.
Try running things that use /tmp as user, for example lxqt's menu or pulseaudio.

## Technical details

* System: 17.03pre99759.f66d782 (Gorilla)  - same version installer

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22413
