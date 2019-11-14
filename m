From: "alexbakker" <alexbakker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libvirt: the default virtual network cannot be removed
Date: Thu, 14 Nov 2019 20:41:34 +0000
Message-ID: <73418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73418
X-GitHub-Login: alexbakker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The default virtual network for libvirt cannot be persistently removed or disabled.

**To Reproduce**
Steps to reproduce the behavior:
1. Enable libvirtd with ``virtualisation.libvirt.enable = true;``.
2. Verify that the default network exists with: ``virsh net-list``.
3. Remove the 'default' network with ``virsh net-destroy default && virsh net-undefine default``.
4. Verify that the default network has been removed with: ``virsh net-list``.
5. Restart libvirtd: ``systemctl restart libvirtd``.
6. Notice that the default network has reappeared.

**Expected behavior**
I expected the 'default' network to still be gone after a restart of libvirtd. 

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.10, NixOS, 19.09.1223.cb2cdab7136 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.1223.cb2cdab7136, home-manager-19.09"`
 - channels(alex): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: libvirt
# a list of nixos modules affected by the problem
module: libvirtd
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73418
