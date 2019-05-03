From: "yurkobb" <yurkobb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: newsboat broken in single-user mode
Date: Fri, 03 May 2019 06:39:16 +0000
Message-ID: <60845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60845
X-GitHub-Login: yurkobb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
This is a consequence of NixOS/nix#2762.

### Steps to reproduce
```
$ nix-env -i newsboat
replacing old 'newsboat-2.14.1'
installing 'newsboat-2.15'
these derivations will be built:
  /nix/store/3krczr2yrnpnjqjaw23a11k543ywnsza-newsboat-2.15.drv
building '/nix/store/3krczr2yrnpnjqjaw23a11k543ywnsza-newsboat-2.15.drv'...
unpacking sources
unpacking source archive /nix/store/ndqhrldc89207rqi8mda8nz6lj4vdpq9-newsboat-2.15.tar.xz
do not know how to unpack source archive /nix/store/ndqhrldc89207rqi8mda8nz6lj4vdpq9-newsboat-2.15.tar.xz
builder for '/nix/store/3krczr2yrnpnjqjaw23a11k543ywnsza-newsboat-2.15.drv' failed with exit code 1
error: build of '/nix/store/3krczr2yrnpnjqjaw23a11k543ywnsza-newsboat-2.15.drv' failed
```

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.0.9-200.fc29.x86_64, Fedora, 29 (Twenty Nine)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(yurb): `"nixpkgs-19.09pre178281.76fad451105"`
 - nixpkgs: `/home/yurb/.nix-defexpr/channels/nixpkgs`
```

cc @nicknovitski @dotlambda

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60845
