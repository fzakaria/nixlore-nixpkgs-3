From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS managing ZFS data sets with spaces in the name
Date: Tue, 12 Sep 2017 13:40:05 +0000
Message-ID: <29273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29273
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
NixOS silently fails when attempting to mount a ZFS data set which has a space in the name

### Steps to reproduce
Assuming you have a zpool called "tank"
Scenario 1:
- sudo zfs create tank/Home\ Videos
- sudo zfs set mountpoint=legacy
- add to your nixos config: fileSystems."/data/Home Videos" = { device = "/tank/Home Videos"; fsType = "zfs"; };
- sudo nixos-rebuild switch
- note that /data/Home Videos is not mounted

Scenario 2:
- sudo zfs rename /tank/Home\ Videos /tank/homevideos
- modify your nixos config to reflect this change: fileSystems."/data/Home Videos" = { device = "/tank/homevideos"; fsType = "zfs"; };
- sudo nixos-rebuild switch
- my system dropped me out of my X11 session and put me into a shell where i couldn't do anything, and rebooting brought me to the same shell where i couldn't do anything...
- reboot and rollback

## Technical details
All my other zfs data sets which have no space in the name work fine and when i both rename /tank/Home Videos to /tank/homevideos as well as the mount point from /data/Home Videos to /data/homevideos everything works fine. I'll also make note that a rogue /data/Home directory was created at some point by nixos during this process.

* System: 17.09beta487.773268eede (Hummingbird)
* Nix version: nix-env (Nix) 1.11.14
* Nixpkgs version: "17.09beta487.773268eede"
* Sandboxing enabled: build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29273
