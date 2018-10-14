From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fwupd: Daemon configuration not found
Date: Sun, 14 Oct 2018 17:15:22 +0000
Message-ID: <48425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48425
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`fwupd` tries to find the `daemon.conf` in the wrong path

```
Oct 14 19:13:02 ryzen .fwupd-wrapped[31046]: Daemon configuration /nix/store/r7xyjbgqzvzhd5m4i6mz0zdmh60vz4kp-fwupd-1.1.1/etc/fwupd/daemon.conf not found
^C
```

### Steps to reproduce
```
services.fwupd.enable  = true;
```

Type
```
sudo fwupdmgr get-devices
```
First time it works, second time it times out.

`fwupd` now starts spamming that it can't find the daemon config to the logs

## Technical details

```[arian@ryzen:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.12, NixOS, 18.09.884.d96c7a35638 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(root): `"nixos-18.09.884.d96c7a35638"`
 - channels(arian): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48425
