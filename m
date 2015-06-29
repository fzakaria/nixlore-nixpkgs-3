From: "michalpalka" <michalpalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Xen fixes
Date: Mon, 29 Jun 2015 12:06:54 +0000
Message-ID: <8556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8556
X-GitHub-Login: michalpalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are fixes I needed to make in order to get Xen running.

To run an example Xen virtual machine, https://nixos.org/wiki/NixOS_and_Xen need to be slightly altered. The following guest configuration worked for me (you should replace the uuid with the uuid of your partition):
```
{ config, pkgs, modulesPath, ... }:

{
  require = [ <nixpkgs/nixos/modules/virtualisation/xen-domU.nix> ];

  fileSystems =
    [ { mountPoint = "/";
        device = "/dev/disk/by-uuid/b3f4a47f-2058-4546-b620-23bbf66a61cf";
      }
    ];
}
```
This is the configuration file that can be placed in `/etc/xen/auto`. The kernel image is a hardcoded nix path, since I haven't found another way of specifying it. This configuration assumes that your boot partition is the lvm partition at /dev/lvm_main/xen1.
```
memory = 512
kernel = '/nix/store/8zz6193wqm8b5i7f0c086cy48cwkc4a1-xen-4.5.0/lib/xen/boot/pv-grub-x86_64.gz'
name = "xen1"
extra = '(hd0)/boot/grub/menu.lst'
disk = [ 'phy:/dev/lvm_main/xen1,xvda1,w' ]
vif = [ '' ]
```
I'm neither a Xen nor a Nix expert, so please review the changes before applying them.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8556
base-commit: 369febb9569bdd3ddb76d8de2db6e27441d13e9f
