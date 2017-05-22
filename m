From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libvirt ssh_image in nix/libvirtd.nix (nixops)
Date: Mon, 22 May 2017 10:52:00 +0000
Message-ID: <25988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25988
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

i use `nixops` with `libvirt backend` and since yesterday it stopped working. but i don't know what i did before it stopped. probably a `nix-channel --update` but not really sure. i ran `nix-collect-garbage -d` which probably removed the disk.qcow2 store path....

ATM i can't even start the VMs so how to approach this problem?
```
[root@nixcloud0001:~]# nixops deploy -d nixcloud-deployment
trace: nixops nixpkgs is /root/nixpkgs
backend> starting...
backend> error: Failed to create domain from /tmp/nixops-tmpd6MJpf/backend-domain.xml
backend> error: Cannot access backing file '/nix/store/9m89xgpy29sgnqp3jljxzsv9bhprkg8v-libvirtd-ssh-image/disk.qcow2' of storage file '/var/lib/libvirt/images/nixops-4f590573-173a-11e7-8325-5e9b022e624a-backend.img' (as uid:0, gid:0): No such file or directory
backend> 
error: command ‘['virsh', '-c', 'qemu:///system', 'create', '/tmp/nixops-tmpd6MJpf/backend-domain.xml']’ failed on machine ‘backend’ (exit code 1)
```
### Steps to reproduce

no clue

## Technical details

# `git grep disk.qcow2` in nixops repo
```
nix/libvirtd-image.nix:          mv $diskImage $out/disk.qcow2
nix/libvirtd.nix:            ${pkgs.vmTools.qemu}/bin/qemu-img create -f qcow2 -b ${base_image}/disk.qcow2 $diskImage
nix/libvirtd.nix:            mv $diskImage $out/disk.qcow2
nix/libvirtd.nix:      example = "/home/alice/base-disk.qcow2";
nixops/backends/libvirtd.py:                               base_image + "/disk.qcow2", self.disk_path])
```
* Nix version: (run `nix-env --version`)

    17.03.1178.8368becca8 (Gorilla)

* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

    "17.03.1178.8368becca8"

* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)

    build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25988
