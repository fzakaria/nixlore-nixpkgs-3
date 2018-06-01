From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Virtualbox guest additions build failure with linuxPackages_latest
Date: Fri, 01 Jun 2018 14:25:40 +0000
Message-ID: <41360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41360
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Virtualbox guest additions do not build when using linuxPackages_latest, Virtualbox 5.2.12 added Linux 4.16 support.

### Steps to reproduce
```
  kernelPackages = pkgs.linuxPackages_latest;
  virtualisation.virtualbox.guest = {
    enable = true;
    x11 = false;
  };
```

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0, NixOS, 17.09.2955.76614894f34 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-18.03.132545.c40fdcd26c2"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41360
