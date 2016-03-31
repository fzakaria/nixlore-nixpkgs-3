From: "guaraqe" <guaraqe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hplip udev rules
Date: Thu, 31 Mar 2016 11:43:24 +0000
Message-ID: <14338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14338
X-GitHub-Login: guaraqe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info
- Kernel: 3.18.26
- System: NixOS 16.09pre79463.d88ae10 (Flounder)
- Nix version: 1.11.2
- Nixpkgs version: 16.09pre79463.d88ae10
## Issue

When adding hplip to CUPS and SANE drivers:

```
# Enable CUPS to print documents.
services.printing = {
 enable = true;
 drivers = [ pkgs.hplip ];
};

# Enable SANE for scanners
hardware.sane = {
 enable = true;
 extraBackends = [ pkgs.hplip ];
};
```

Then `nixos-rebuild switch` fails with:

```
/nix/store/acr5li34vir6vjypx924whcakr9riyrg-udev-rules/56-hpmud.rules
(originally from /nix/store/k2gyds3b93bg0addsys75rvxw4isyqj3-hplip-3.15.9/etc/udev/rules.d/56-hpmud.rules)
contains references to /bin/sh, /bin/sh, /usr/bin/nohup and /usr/bin/hp-config_usb_printer
```

I'm not sure how to solve that, the source would have to be changed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14338
