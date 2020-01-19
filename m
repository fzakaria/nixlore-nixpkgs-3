From: "thilobillerbeck" <thilobillerbeck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild fails, when xserver.videoDrivers is set to [ "amdgpu-pro" ]
Date: Sun, 19 Jan 2020 14:46:01 +0000
Message-ID: <78031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78031
X-GitHub-Login: thilobillerbeck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When I switch my video drivers to "amdgpu-pro", my rebuild fails with the error message: 
```
error: unsupported xorg abiCompat 1.19 for xorg-server-1.20.5
(use '--show-trace' to show detailed location information)
```
Additionally, when I use `boot.kernelPackages = pkgs.linuxPackages_latest;`, it has a conflict with a `boot.kernelPackages` in the amdgpu_pro module.
```
The option `boot.kernelPackages' has conflicting definitions, in `/path/to/my/config/hardware.nix' and `/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/hardware/video/amdgpu-pro.nix'.
```
**To Reproduce**
Steps to reproduce the behavior:
1. set `services.xserver.videoDrivers` to `[ "amdgpu-pro" ];`
2. `nixos-rebuild switch`
3. To reproduce the secound error: set `boot.kernelPackages` to `pkgs.linuxPackages_latest;`

**Expected behavior**
The rebuild should run without errors, and X should use the amdgpu-pro drivers after a reboot.

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.13, NixOS, 19.09.1912.5b9eee22acf (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(thilo): `""`
 - channels(root): `"nixos-19.09.1912.5b9eee22acf, nixos-unstable-20.03pre209690.c438ce12a85"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- services.xserver.videoDrivers
module:
- /modules/hardware/video/amdgpu-pro.nix
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/78031
