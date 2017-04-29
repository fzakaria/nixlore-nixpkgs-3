From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] display-manager: systemd-udev-settle serves no purpose, boot 10% faster
Date: Sat, 29 Apr 2017 03:34:49 +0000
Message-ID: <25311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25311
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

```systemd-udev-settle.service``` is a leftover from a time when it was possible to say "now all the hardware I will ever need has shown up" and really doesn't make sense in the very dynamic world of today. Additionally is slows down boot by about 1.2 seconds on the hardware I have available.

Yet it is pulled in by the following units:

``` shell
$ ag udev-settle | grep -i -e req -e want

nixos/modules/services/hardware/brltty.nix:42:     wants = [ "systemd-udev-settle.service" ];
nixos/modules/services/scheduling/atd.nix:73:      wants = [ "systemd-udev-settle.service" ];
nixos/modules/services/x11/xserver.nix:528:        wants = [ "systemd-udev-settle.service" ];
nixos/modules/tasks/filesystems/zfs.nix:338:       requires = [ "systemd-udev-settle.service" ];
```

I don't have any experience with braille displays or ZFS to say if it is truly needed here so I have left these out, but for ```atd``` and ```display-manager``` it's pointless.

It's tested here on 2 physical machines (a regular desktop and a laptop with a dm-crypt encrypted home) and apart from the improvement in boot speed there is no difference.

All units with default dependencies (ie without ```DefaultDependencies=no```) get an implicit ```After=basic.target``` which implies ```After=local-fs.target``` so that's why I ripped that out of
```display-manager.service``` while at it.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25311
base-commit: 22d313b421eabf56928416501b8974119d7c9459
