From: "hdhog" <hdhog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unit -.mount is masked.
Date: Sun, 08 Dec 2019 10:09:04 +0000
Message-ID: <75233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75233
X-GitHub-Login: hdhog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

**nix-info**
```
system: "x86_64-linux", multi-user?: yes, version: nix-env (Nix) 2.3, channels(root): "nixos-19.09.1529.808d3c6d123", nixpkgs: /nix/var/nix/profiles/per-user/root/channels/nixos
```

**nixos-rebuild switch --upgrade**

```
unpacking channels...
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/y7wbjnkj29rc9amxrb6knpy5q718lpi4-system-units.drv
  /nix/store/p4ffrhcadldczxm4qj3ic1gcc6kxp1b5-etc.drv
  /nix/store/3cbv87wh8570w1b4jk5sh2rr8ccpkqh0-nixos-system-wkhost-19.09.1529.808d3c6d123.drv
building '/nix/store/y7wbjnkj29rc9amxrb6knpy5q718lpi4-system-units.drv'...
building '/nix/store/p4ffrhcadldczxm4qj3ic1gcc6kxp1b5-etc.drv'...
building '/nix/store/3cbv87wh8570w1b4jk5sh2rr8ccpkqh0-nixos-system-wkhost-19.09.1529.808d3c6d123.drv'...
activating the configuration...
setting up /etc...
reloading user units for hdhog...
setting up tmpfiles
Failed to start basic.target: Unit -.mount is masked.
Failed to start graphical.target: Unit -.mount is masked.
Failed to start local-fs.target: Unit boot.mount is masked.
Failed to start multi-user.target: Unit -.mount is masked.
Failed to start swap.target: Unit -.mount is masked.
warning: error(s) occurred while switching to the new configuration

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75233
