From: "fatpat" <fatpat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: devmon can cause devices to be mounted twice (or more)
Date: Sat, 13 Oct 2018 16:23:26 +0000
Message-ID: <48324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48324
X-GitHub-Login: fatpat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When the devmon service is running, it can mount an inserted device multiple time (for each logged in users) and this cause, obviously, corruption situations.


### Steps to reproduce
- Enable the **devmon** service (`services.devmon.enable = true;`)
- logged in as several users, for example:
  - **root** in the console
  - **user1** via the Display Manager 
- insert a removable device and wait for it to be auto mounted.
- check it's been mounted twice:
```sh
[fat@fat-openio:~]$ mount | grep sda
/dev/sda1 on /media/sda1-usb-Generic-_SD_MMC_ type vfat (rw,nosuid,nodev,noexec,noatime,fmask=0133,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,utf8,errors=remount-ro)
/dev/sda1 on /run/media/fat/3034-3734 type vfat (rw,nosuid,nodev,noexec,noatime,fmask=0133,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,utf8,errors=remount-ro,uhelper=udisks2)
```

## Technical details

Running `systemctl status` shows devmon is running twice which explains the double mount.

```sh
[fat@fat-openio:~]$ systemctl status
● fat-openio
    State: running
     Jobs: 0 queued
   Failed: 0 units
    Since: Sat 2018-10-13 17:21:49 CEST; 57min ago
   CGroup: /
           ├─user.slice
           │ ├─user-0.slice
           │ │ ├─session-4.scope
           │ │ │ ├─ 1565 /nix/store/vykxgkzyajk45y0nl7cal99wymv1snxg-shadow-4.6/bin/login --
           │ │ │ └─16156 -bash
           │ │ └─user@0.service
           │ │   ├─init.scope
           │ │   │ ├─16149 /nix/store/h3pzqhlqsfh3vads4f0m8abp6pjr45jx-systemd-239/lib/systemd/systemd --user
           │ │   │ └─16150 (sd-pam)
           │ │   └─devmon.service
           │ │     ├─16154 /nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash /nix/store/vv3cp40w0pmvksgh9hrvlfq2m2y>
           │ │     └─16198 /nix/store/vv3cp40w0pmvksgh9hrvlfq2m2yb66hr-udevil-0.4.4/bin/udevil --monitor
           │ └─user-1000.slice
           │   ├─user@1000.service
           │   │ ├─init.scope
           │   │ │ ├─2173 /nix/store/h3pzqhlqsfh3vads4f0m8abp6pjr45jx-systemd-239/lib/systemd/systemd --user
           │   │ │ └─2174 (sd-pam)
           │   │ └─devmon.service
           │   │   ├─2180 /nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash /nix/store/vv3cp40w0pmvksgh9hrvlfq2m2yb>
           │   │   └─2585 /nix/store/vv3cp40w0pmvksgh9hrvlfq2m2yb66hr-udevil-0.4.4/bin/udevil --monitor
...
```

```sh
[fat@fat-openio:~]$ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/kic17fw8wil74k04kzh3dha43izrr9j3-bash-interactive-4.4-p23-dev
copying path '/nix/store/kic17fw8wil74k04kzh3dha43izrr9j3-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.74, NixOS, 18.09.807.1ada6fcde10 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(root): `"nixos-18.09.807.1ada6fcde10, nixos-hardware"`
 - channels(fat): `"nixos-unstable-19.03pre154487.0a7e258012b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48324
