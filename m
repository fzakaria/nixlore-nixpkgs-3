From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: recent `_module.args.pkgs` errors over missing `system.slice`
Date: Sat, 18 Aug 2018 17:44:50 +0000
Message-ID: <45308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45308
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Pinning `_module.args.pkgs` on a nixpkgs commits from https://github.com/NixOS/nixpkgs/pull/43682/commits/7098b0fcdfd7fa4b82c036d8116b60b78f497316 I'm getting the following build error:
```
building '/nix/store/8pzgi5p8cskvhvznr1pzdra34rmqxcfv-system-units.drv'...
missing /nix/store/dsw42cg2n5qh5v6vxm9i1qh279fa4bw2-systemd-239/example/systemd/system/system.slice
builder for '/nix/store/8pzgi5p8cskvhvznr1pzdra34rmqxcfv-system-units.drv' failed with exit code 1
```
This seems related to the removal of `system.slice` in https://github.com/systemd/systemd/commit/d8e5a9338278d6602a0c552f01f298771a384798.

### Steps to reproduce
`sudo nixos-rebuild switch` using config in https://github.com/tycho01/nix-config/tree/pin/

## Technical details

`nix-shell -p nix-info --run "nix-info -m"` output:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.48, NixOS, 18.03.132646.08d245eb31a (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.03.132646.08d245eb31a"`
 - channels(tycho): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45308
