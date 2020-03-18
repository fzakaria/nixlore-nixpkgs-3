From: "kaldonir" <kaldonir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS: switch-to-configuration script does not correctly add a boot entry when executed standalone
Date: Wed, 18 Mar 2020 12:56:17 +0000
Message-ID: <82851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82851
X-GitHub-Login: kaldonir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Activating a NixOS configuration not through `nixos-rebuild switch`, but through `${(pkgs.nixos ./configuration.nix).toplevel}/bin/switch-to-configuration switch` does activate the configuration correctly, but does not correctly add a boot entry.

The help text of the `switch-to-configuration` script states that `switch` should make this configuration the boot default.

The concrete symptoms differ between the different boot loaders:
- For GRUB, the default boot is updated, but no boot entries for older generations are created.
- For systemd boot, the new generation is not even accessible through the default boot entry.

**To Reproduce**
Steps to reproduce the behavior on a UEFI system:
1. `cd /etc/nixos/`
2. Change something in `configuration.nix`
2. `sudo nix-build -E "with import <nixpkgs> { }; (nixos ./configuration.nix).toplevel"`
3. `result/bin/switch-to-configuration switch`
4. Observe that the change has been applied
5. Reboot
6. Observe that the change has been reverted

**Expected behavior**
The `switch-to-configuration` script should work in a standalone manner, and its help text should match its behaviour.

**Additional context**
The grub and systemd boot scripts in `nixos/modules/system/boot/loader/` assume that the target generation has been addded to `/nix/var/nix/profiles/system`. This happens when I run `nixos-rebuild switch`, but is not a part of the `switch-to-configuration` script.

A workaround is to run `nix-env -p /nix/var/nix/profiles/system --set ./result` before running `switch-to-configuration`.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.24, NixOS, 19.09pre-git (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nixos-19.09.2229.d7843c8add6"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82851
