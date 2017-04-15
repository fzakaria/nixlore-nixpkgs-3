From: "johnramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to mount nfs shares as user in dolphin using KDE
Date: Sat, 15 Apr 2017 01:21:03 +0000
Message-ID: <24913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24913
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have setup NFS mounts that should be available to users but I am unable to mount them in dolphin. I have installed `nixos.kdeApplications.dolphin-plugins` and `nixos.kdeApplications.kdenetwork-filesharing` as well as `nfs-utils`. I'm able to visit the share as my user from the command line, and as soon as I have done that the shares are available in dolphin. The problem is after boot they're unavailable until I have visited the share from the command line. I know it is possible to have this working since I have the exact same setup working properly on Arch.

When visited from dolphin I get the message:

> An error occurred while accessing '/mnt/tank/media/Downloads/Incomplete on lilan.ramsden.network', the system responded: mount.nfs: not installed setuid - "user" NFS mounts not supported.

I have tried nfsv4, user mount option and users mount option. All give a similar error.

### Steps to reproduce

Attempt to reach user mountable shares from dolphin.

## Technical details

My mount setup:

```
  fileSystems."/mnt/lilan/media/Downloading/Downloads/Incomplete" =
    { device = "lilan.ramsden.network:/mnt/tank/media/Downloads/Incomplete";
      fsType = "nfs";
      options = [ "noauto" "x-systemd.automount" "x-systemd.device-timeout=175" "timeo=15" "x-systemd.idle-timeout=1min" "user" ];
    };
```

* System: (NixOS: 17.03.928.69d9061908 (Gorilla))
* Nix version: (nix-env (Nix) 1.11.8)
* Nixpkgs version: ("17.03.928.69d9061908")

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24913
