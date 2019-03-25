From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-info: multi-user? "no" when run as root
Date: Mon, 25 Mar 2019 13:29:54 +0000
Message-ID: <58254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58254
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Does that makes sense?

### Steps to reproduce

```
[root@ethmoid:~]# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.108, NixOS, 18.09.2390.40e716b92a7 (Jellyfish)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.2390.40e716b92a7, nixos-hardware, nixos-unstable-19.09pre173166.373488e6f4c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

```
[davidak@ethmoid:~]$ nix-shell -p nix-info --run "nix-info -m"
/nix/store/a6rf8a474z5y01w4ld2v54d24kyqcxag-stdenv-linux/setup: line 784: /run/user/1000/env-vars: Permission denied
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.108, NixOS, 18.09.2390.40e716b92a7 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.2390.40e716b92a7, nixos-hardware, nixos-unstable-19.09pre173166.373488e6f4c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

## Technical details

See above ;)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58254
