From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot load kvm_intel inside a VM (nested virtualisation)
Date: Fri, 04 Aug 2017 11:24:07 +0000
Message-ID: <27930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27930
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I'm running a nixos VM on KVM (openstack with libvirt). I try to use KVM inside this VM but I cannot load the `kvm_intel` kernel module.
```
modprobe kvm_intel
modprobe: ERROR: could not insert 'kvm_intel': Input/output error
```
On the same environment, I successfully load the kvm_intel module on a ubuntu VM. So, the host support the nested virtualisation.

Is someone using nested KVM virtualisation on Nixos ?

### Steps to reproduce
I reproduce by running a nixos test VM on my laptop () but I'm really not sure if this kind of VM can support nested virtualisation:
```nix-build nixos/tests/openssh.nix -A driver && result/bin/nixos-run-vms```
Log as root and type:
```
# modprobe kvm
# modprobe kvm_intel
modprobe: ERROR: could not insert 'kvm_intel': Input/output error
```
## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
The image has been genereated by `system.build.novaImage`.
Linux nixos 4.9.35 #1-NixOS SMP Thu Jun 29 11:00:49 UTC 2017 x86_64 GNU/Linux
* Nix version: (run `nix-env --version`)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
17.03.1449.2e983f14f6
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27930
