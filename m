From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gsmartcontrol and ario collide
Date: Wed, 28 Mar 2018 09:59:49 +0000
Message-ID: <37981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37981
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have `gsmartcontrol` installed

```
$ which gsmartcontrol
/home/m/.nix-profile/bin/gsmartcontrol
```

and wanted to install `ario`: 

```
$ nix-env -iA nixos.ario
installing 'ario-1.5.1'
building '/nix/store/rp77jbk9b8r597477gl6wdn0fcxy82k1-user-environment.drv'...
error: Packages '/nix/store/w1ns1nmfnydymswfqznqkckhgla4hfq0-gsmartcontrol-0.8.7/share/icons/hicolor/icon-theme.cache' and '/nix/store/ia576bhbypi1vhjgikyxyqx0g0vqy8d8-ario-1.5.1/share/icons/hicolor/icon-theme.cache' have the same priority '5'use 'nix-env --set-flag priority NUMBER INSTALLED_PKGNAME' to change the priority of one of the conflicting packages ('0' being the highest priority)
builder for '/nix/store/rp77jbk9b8r597477gl6wdn0fcxy82k1-user-environment.drv' failed with exit code 1
error: build of '/nix/store/rp77jbk9b8r597477gl6wdn0fcxy82k1-user-environment.drv' failed
```

### Steps to reproduce

```
nix-env -iA nixos.gsmartcontrol
nix-env -iA nixos.ario
```


## Technical details

- system: `"x86_64-linux"`
 - host os: `Linux 4.14.24, NixOS, 18.09pre133621.56fb68dcef4 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos-18.09pre133621.56fb68dcef4"`
 - channels(m): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37981
