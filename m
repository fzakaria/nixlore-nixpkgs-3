From: "lightdiscord" <lightdiscord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: robo3t - missing shared library
Date: Tue, 01 May 2018 15:53:32 +0000
Message-ID: <39817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39817
X-GitHub-Login: lightdiscord
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Error while loading shared libraries `libGL.so.1`, can't open shared object file (no such file or directory)

### Steps to reproduce

With nix-shell
```bash
$ nix-shell -p robo3t
$ robo3t
/nix/store/6ksdb7ry873q1inaqvvri8548qyahjn6-robo3t-1.1.1/lib/robo3t/bin/robo3t: error while loading shared libraries: libGL.so.1: cannot open shared object file: No such file or directory
```

With configuration.nix
```nix
environment.systemPackages = [
    pkgs.robo3t
];
```
```bash
$ sudo nixos-rebuild switch
$ robo3t
/nix/store/6ksdb7ry873q1inaqvvri8548qyahjn6-robo3t-1.1.1/lib/robo3t/bin/robo3t: error while loading shared libraries: libGL.so.1: cannot open shared object file: No such file or directory
```

## Technical details

```bash
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.16.3, NixOS, 18.09pre137749.b5fd3a0bc70 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(arnaud): `"nixos"`
 - channels(root): `"nixos-18.09pre137749.b5fd3a0bc70"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39817
