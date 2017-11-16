From: "r-raymond" <r-raymond@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: logcheck service can't be built
Date: Thu, 16 Nov 2017 12:01:27 +0000
Message-ID: <31738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31738
X-GitHub-Login: r-raymond
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
enabling logcheck and rebuilding fails with

```
rm: cannot remove '/nix/store/hpb436ns0596slhmak5kr6qqscx1jpa3-logcheck-default-rules/logcheck.logfiles.d': Is a directory
builder for ‘/nix/store/q9j4wg379rm120b1iy2j7sq5sgv87zjc-logcheck-default-rules.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/0lb0k7nz6v6sj2vp8b0qq530lpiapbmg-logcheck-rules-dir.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/javg11sqs1ray7q4vd5hb84p1d1hfxzg-system-crontab.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/5xylxy6s949x9sj0g02a9d8lk5ysf5z0-crontabs.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/33gg6cr43wjv2qi8199nm03009917fkv-etc.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/54jsznh81gfwmwzdqa3vljkn19qlc2kf-nixos-system-desktop-17.09.2029.ab36c74390.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/54jsznh81gfwmwzdqa3vljkn19qlc2kf-nixos-system-desktop-17.09.2029.ab36c74390.drv’ failed
```


### Steps to reproduce
add 
```
services.logcheck.enable = true;
```
to `configuration.nix` then `nixos-rebuilt switch`


## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.61, NixOS, 17.09.2029.ab36c74390 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-17.09.2029.ab36c74390, unstable-17.09pre110213.01c3847b9c"`
 - channels(user): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31738
