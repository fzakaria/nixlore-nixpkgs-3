From: "TimKlampe" <TimKlampe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libvirt: Failed to initialize a valid firewall backend
Date: Wed, 18 Dec 2019 15:48:39 +0000
Message-ID: <75878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75878
X-GitHub-Login: TimKlampe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Using the latest packages from the unstable channel I am unable to enable the default virsh network. The error indicates an issue with the firewall backend, but I disabled the firewall systemwide through:
_networking.firewall.enable = false;_

What am I missing here? 

### Steps to reproduce

```
sudo virsh net-list --all
 Name      State      Autostart   Persistent
----------------------------------------------
 default   inactive   yes         yes
```

```
sudo virsh net-start default
error: Failed to start network default
error: internal error: Failed to initialize a valid firewall backend
```

## Technical details

- system: `"x86_64-linux"`
 - host os: `Linux 5.4.3, NixOS, 20.03pre205710.352f030b715 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(root): `"nixos-20.03pre205710.352f030b715"`
 - channels(tim): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75878
