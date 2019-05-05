From: "matthias-t" <matthias-t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: initrd networking not working on aarch64
Date: Sun, 05 May 2019 17:24:50 +0000
Message-ID: <60999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60999
X-GitHub-Login: matthias-t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I can't get initrd networking to work on aarch64.

```console
$ dmesg
...
stage-1-init: modprobe: FATAL: Module af_packet not found in directory /lib/modules/5.0.10
...
```

### Steps to reproduce

- set `boot.initrd.network.enable = true` and `boot.initrd.kernelModules = [ "..." ]`
- rebuild
- reboot

## Technical details

```console
$ zgrep PACKET /proc/config.gz
CONFIG_PACKET=y
CONFIG_PACKET_DIAG=m
CONFIG_NET_VENDOR_PACKET_ENGINES=y 
```

- hardware: Raspberry Pi 3 Model B
- ethernet driver: `smsc95xx`

***
 - system: `"aarch64-linux"`
 - host os: `Linux 5.0.10, NixOS, 19.09pre178260.190727db4ea (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre178260.190727db4ea"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60999
