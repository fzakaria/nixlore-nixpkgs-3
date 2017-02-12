From: "phi-gamma" <phi-gamma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: grub.cfg not updated
Date: Sun, 12 Feb 2017 19:11:44 +0000
Message-ID: <22709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22709
X-GitHub-Login: phi-gamma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

``nixos-rebuild switch`` isn’t permanent on my system.

### Steps to reproduce

    # readlink /run/current-system
    /nix/store/m2cmdyw74m9smnc8g4nnviqcwpbndq50-nixos-system-kokytos-16.09.1650.d2cd8a0
    # grep m2cmdyw74m9smnc8g4nnviqcwpbndq50 /boot/grub/grub.cfg
      linux ($drive2)/nix/store/jxiz0q5q98yi5bw8hajzdnwrjkx5m6iz-linux-4.4.47/bzImage systemConfig=/nix/store/m2cmdyw74m9smnc8g4nnviqcwpbndq50-nixos-system-kokytos-16.09.1650.d2cd8a0 init=/nix/store/m2cmdyw74m9smnc8g4nnviqcwpbndq50-nixos-system-kokytos-16.09.1650.d2cd8a0/init loglevel=4
      linux ($drive2)/nix/store/jxiz0q5q98yi5bw8hajzdnwrjkx5m6iz-linux-4.4.47/bzImage systemConfig=/nix/store/m2cmdyw74m9smnc8g4nnviqcwpbndq50-nixos-system-kokytos-16.09.1650.d2cd8a0 init=/nix/store/m2cmdyw74m9smnc8g4nnviqcwpbndq50-nixos-system-kokytos-16.09.1650.d2cd8a0/init loglevel=4
    # nixos-rebuild switch
    building Nix...
    building the system configuration...
    updating GRUB 1 menu...
    stopping the following units: ntpd.service
    activating the configuration...
    setting up /etc...
    removing user ‘ntp’
    reloading the following units: dbus.service
    # readlink /run/current-system
    /nix/store/aa08qn6y9490c0ch9xdj902wx1gh3rxd-nixos-system-kokytos-16.09.1694.019dcc3

At this point the configuration changes are applied. But no entry
in grub.cfg has been made for the generation (diff shows no
change):

    # grep aa08qn6y9490c0ch9xdj902wx1gh3rxd /boot/grub/grub.cfg
    # echo $?
    1

After I reboot and log in again:

    # readlink /run/current-system
    /nix/store/m2cmdyw74m9smnc8g4nnviqcwpbndq50-nixos-system-kokytos-16.09.1650.d2cd8a0

And none of the changes to the configuration stick around.

## Technical details

The system is Nixos running as Xen guest (same behavior as PV and
HVM):

    # nixos-version
    16.09.1650.d2cd8a0 (Flounder)
    # nix-env --version
    # nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
    "16.09.1694.019dcc3"
    nix-env (Nix) 1.11.6

Installed last week from this image:

    db521a4ea12c4592ebe18839466970d0  nixos-minimal-16.09.1650.d2cd8a0-x86_64-linux.iso

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22709
