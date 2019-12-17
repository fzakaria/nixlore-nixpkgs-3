From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virtualbox: fails to start VMs, "Kernel driver not accessible"
Date: Tue, 17 Dec 2019 00:45:44 +0000
Message-ID: <75808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75808
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

VirtualBox fails to start any VMs on my systems. I am on kernel 4.19.89, my user is a member of the "vboxusers" group, I deleted the dotfiles `.VirtualBox` and `VirtualBox VMs`.
VirttualBox was enabled using `virtualisation.virtualbox.host.enable = true;` in the configuration.nix and the kernel modules `vboxdrv, vboxnetadp, vboxnetflt` are loaded.

The VirtualBox Qt gui gives the error message "Kernel driver not accessible" and trying to start the same VM via VBoxManage results in

```
$ VBoxManage startvm "09267417-c6b7-4efc-adea-f18bc20341bc" --type headless
Waiting for VM "09267417-c6b7-4efc-adea-f18bc20341bc" to power on...
VBoxManage: error: The virtual machine 'sailfishx-patcher-f5321_sailfish_image_patcher_1576542468708_53472' has terminated unexpectedly during startup with exit code 1 (0x1)
VBoxManage: error: Details: code NS_ERROR_FAILURE (0x80004005), component MachineWrap, interface IMachine
```

**To Reproduce**
Steps to reproduce the behavior:
1. Adapt your system configuration according to this:
```
virtualisation.virtualbox.host.enable = true;
users.extraGroups.vboxusers.members = [ "user-with-access-to-virtualbox" ];
```
2. Try starting an existing VM or create a new one in `VirtualBox`

**Expected behavior**
The VirtualBox VM is expected to start.

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.89, NixOS, 19.09.1590.d85e435b7bd (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"home-manager-19.09, nixos-19.09.1590.d85e435b7bd, nixos-unstable-20.03pre204199.3140fa89c51"`
 - channels(user): `"home-manager-19.03"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: nixpkgs.virtualbox
# a list of nixos modules affected by the problem
module: virtualisation/virtualbox-host
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75808
