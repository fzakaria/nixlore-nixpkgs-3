From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd-boot-builder fails when fwupd is present
Date: Tue, 02 Oct 2018 01:36:47 +0000
Message-ID: <47640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47640
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

fwupd creates a directory at `<ESP path>/efi/nixos/fw`, for storing firmware updates pending installation.  systemd-boot-builder appears to assume that it can delete everything in `<ESP path>/efi/nixos`, which is probably true, but it also assumes that everything in that directory will be a plain file.  `fw/` is a directory.

### Steps to reproduce

Set `services.fwupd.enable` and run `fwupdmgr refresh; fwupdmgr get-updates` (or maybe `fwupdmgr update`?).  See that `/boot/EFI/nixos/fwupdx64.efi` and `/boot/EFI/nixos/fw/` have been created.  Now try doing a `nixos-rebuild boot` and you should get the following error message:
```
$ sudo nixos-rebuild boot
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/0ch4lbqi2ivwg1q0ii3hcjzh51ap5j1y-initrd.drv
  /nix/store/a66ravdrgsl22pn8qylp34r35cqfr7v0-nixos-system-mintaka-19.03.git.5abc64f.drv
building '/nix/store/0ch4lbqi2ivwg1q0ii3hcjzh51ap5j1y-initrd.drv'...
91441 blocks
building '/nix/store/a66ravdrgsl22pn8qylp34r35cqfr7v0-nixos-system-mintaka-19.03.git.5abc64f.drv'...
Traceback (most recent call last):
  File "/nix/store/qxhzmkkwwaln0wj8h3h8sl3jppijnmdm-systemd-boot-builder.py", line 211, in <module>
    main()
  File "/nix/store/qxhzmkkwwaln0wj8h3h8sl3jppijnmdm-systemd-boot-builder.py", line 196, in main
    remove_old_entries(gens)
  File "/nix/store/qxhzmkkwwaln0wj8h3h8sl3jppijnmdm-systemd-boot-builder.py", line 149, in remove_old_entries
    os.unlink(path)
IsADirectoryError: [Errno 21] Is a directory: '/boot/efi/nixos/fw'
warning: error(s) occurred while switching to the new configuration
```
## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.7, NixOS, 19.03.git.5abc64f (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(root): `""`
 - nixpkgs: `/home/benley/p/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47640
