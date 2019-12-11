From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lxc launch fails: Too many open files (regression from 19.09)
Date: Wed, 11 Dec 2019 00:05:12 +0000
Message-ID: <75467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75467
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`lxc launch ubuntu:18.04` fails on NixOS unstable (20.03) with an error like this:

`Creating the container`
`Error: Failed instance creation: Create container from image: Failed to create image volume: Unpack failed, Failed to run: unsquashfs -f -d /var/lib/lxd/storage-pools/default/images/f75468c572cc50eca7f76391182e6fdaf58431f84c3d35a2c92e83814e701698_tmp/rootfs -n /var/lib/lxd/images/f75468c572cc50eca7f76391182e6fdaf58431f84c3d35a2c92e83814e701698.rootfs: FATAL ERROR:write_file: failed to create file /var/lib/lxd/storage-pools/default/images/f75468c572cc50eca7f76391182e6fdaf58431f84c3d35a2c92e83814e701698_tmp/rootfs/usr/lib/klibc/bin/run-init, because Too many open files.`

This worked in NixOS 19.09.

**To Reproduce**
This can be reproduced on the nixos-minimal live CD. I checked that nixos-minimal-19.09.1548.3a1861fcabc-x86_64-linux.iso works and nixos-minimal-20.03pre204199.3140fa89c51-x86_64-linux.iso fails.

Steps to reproduce the behavior:
1. Configure `virtualisation.lxd.enable = true;` in `/etc/nixos/configuration.nix`, and `sudo nixos-rebuild switch`
2. `sudo lxd init --auto`
3. `sudo lxc launch ubuntu:18.04`

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.1, NixOS, 20.03.git.18f39bf (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(root): `"nixos-20.03pre204199.3140fa89c51"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: [lxd]
# a list of nixos modules affected by the problem
module: [virtualisation.lxd]
```

cc: @fpletz @wucke13

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75467
