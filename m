From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: appimage-run can't run pennywise
Date: Sat, 07 Sep 2019 14:23:19 +0000
Message-ID: <68267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68267
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Can't run [Pennywise's AppImage](https://github.com/kamranahmedse/pennywise)



**To Reproduce**
Steps to reproduce the behavior:
1. download Pennywise's Appimage https://github.com/kamranahmedse/pennywise/releases/download/v0.8.0/pennywise-0.8.0-x86_64.AppImage
2. try to run it
```
appimage-run ~/Download/pennywise-0.8.0-x86_64.AppImage
/nix/store/cinw572b38aln37glr0zb8lxwrgaffl4-bash-4.4-p23/bin/bash: warning: setlocale: LC_ALL: cannot change locale (fr_FR.UTF-8)
/bin/bash: warning: setlocale: LC_ALL: cannot change locale (fr_FR.UTF-8)
/home/pinage404/.cache/appimage-run/781bcc576d55ae99bbe7f988eb259b7a21c584c925a5f7181578a81ccc0bb50d//squashfs-root/pennywise: error while loading shared libraries: libatspi.so.0: cannot open shared object file: No such file or directory
```

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.67, NixOS, 19.03.173322.67135fbcc5d (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(pinage404): `"home-manager-19.03, nixos-19.03.173450.609fe21661d, nixos-unstable-19.09pre191617.4e60699fa72"`
 - channels(root): `"nixos-19.03.173453.0d79decdb3b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

don't know, but it should be here https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/appimage/default.nix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68267
