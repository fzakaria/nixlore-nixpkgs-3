From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome-boxes: can't start vms created in different versions
Date: Wed, 20 Mar 2019 00:17:49 +0000
Message-ID: <57931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57931
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### GNOME Boxes can't start vms created in different versions
Different versions of gnome-boxes cannot start vms created in other versions.
Specifically when the path to `qemu` in its [wrapper](https://github.com/NixOS/nixpkgs/blob/2fcb11a2442b27834db87b2f62511037c31b5e36/pkgs/desktops/gnome-3/apps/gnome-boxes/default.nix#L39) changes.


### Steps to reproduce
1. Start gnome-boxes
2. Create a vm
3. Close gnome-boxes
4. Start a different version of gnome boxes that changes the path to `qemu` in it's wrapper
5. Try to start vm
6. Fails with error

```
libvirt-broker.vala:66: Failed to update domain 'boxes-unknown': Failed to set domain configuration: Cannot check QEMU binary /nix/store/ian3p070vi59ikljv6a1pb8sa8k75dz8-qemu-3.1.0/bin/qemu-system-x86_64: No such file or directory
```

### Notes
I think this sounds more like a  bug in `gnome-boxes` if anything.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57931
