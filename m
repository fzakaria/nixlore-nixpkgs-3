From: "lrworth" <lrworth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qt-full-5.11.1 on macOS incorrectly depends on bluez
Date: Mon, 17 Dec 2018 12:13:10 +0000
Message-ID: <52434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52434
X-GitHub-Login: lrworth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

qt-full-5.11.1 cannot be installed on macOS because of a dependency on bluez, which is only available on Linux.

### Steps to reproduce

```
➜  ~ nix-env -i qt-full-5.11.1
installing 'qt-full-5.11.1'
error: Package ‘bluez-5.50’ in /nix/store/j956msyywdw56ws3g2iq3bqmjgq1c2hg-nixpkgs-19.03pre161900.61c3169a0e1/nixpkgs/pkgs/os-specific/linux/bluez/default.nix:89 is not supported on ‘x86_64-apple-darwin’, refusing to evaluate.
```

## Technical details

```these paths will be fetched (0.01 MiB download, 0.03 MiB unpacked):
  /nix/store/a4dxvb46m8ybvh7b2ygad3s6pv7hi2ln-nix-info
  /nix/store/bl9bjrg9d4c73l66zxhadddaqcjc67kx-DarwinTools-1
copying path '/nix/store/bl9bjrg9d4c73l66zxhadddaqcjc67kx-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/a4dxvb46m8ybvh7b2ygad3s6pv7hi2ln-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.2.0, macOS 10.14.1`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.3`
 - channels(lukeworth): `"nixpkgs-19.03pre161900.61c3169a0e1"`
 - nixpkgs: `/Users/lukeworth/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52434
