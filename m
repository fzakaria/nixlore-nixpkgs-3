From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pacman: failed to initialize alpm library
Date: Thu, 27 Dec 2018 16:51:11 +0000
Message-ID: <52981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52981
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Installing and running `pacman` yields

```
$ pacman
error: failed to initialize alpm library
(could not create database: /nix/store/67p566hmlawhmdvf44hssznnhcvhbr9n-pacman-5.1.1/var/lib/pacman/)
```

The same error is printed when `makepkg` is run with a valid `PKGBUILD`.

### Steps to reproduce
1. Add `pacman` to your system's `environment.systemPackages`.
2. Switch to the new system.
3. Run `pacman`.


## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.87, NixOS, 18.09.1228.a4c4cbb613c (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1228.a4c4cbb613c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

`pacman` is installed from `nixos-unstable` 44b02b52ea6a49674f124f50009299f192ed78bb.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52981
