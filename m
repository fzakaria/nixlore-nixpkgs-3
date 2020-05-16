From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: amdgpu-pro not usable
Date: Sat, 16 May 2020 21:38:55 +0000
Message-ID: <87984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87984
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I try to use OpenCL on a Radeon RX 480 GPU. It don't work with `amdgpu` driver, so i wanted to try `amdgpu-pro`. But nixos-rebuild fails:

```
[root@gaming:~]# nixos-rebuild switch
building Nix...
building the system configuration...
error: unsupported xorg abiCompat 1.19 for xorg-server-1.20.8
(use '--show-trace' to show detailed location information)
```

There where ABI incompatibilities before. Maybe that helps: https://github.com/NixOS/nixpkgs/blob/b0ccd6dd16909c8639c2d9bee7dd2a2a0ac74c30/nixos/doc/manual/release-notes/rl-1703.xml#L48-L50

**To Reproduce**
Steps to reproduce the behavior:
1. select `amdgpu-pro` driver

```
  services.xserver.videoDrivers = [ "amdgpu-pro" ];
  nixpkgs.config.allowUnfree = true;
```

2. `nixos-rebuild switch`

**Expected behavior**
usable driver

**Notify maintainers**
for amdgpu-pro: @corngood
for xorg: ?

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.13, NixOS, 20.03.1879.91cdcf31357 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.03.1879.91cdcf31357, nixos-hardware, nixos-unstable-20.09pre225931.32b8ed73809"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/87984
