From: "wfranzini" <wfranzini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zeal-0.5.0 linked against missing libQt5Core.so.5
Date: Fri, 16 Feb 2018 09:47:43 +0000
Message-ID: <35031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35031
X-GitHub-Login: wfranzini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

zeal-0.5.0 is linked against missing libQt5Core.so.5

```
$ ldd ~/.nix-profile/bin/zeal | grep 'not found'
        libQt5Core.so.5 => not found
        libQt5Core.so.5 => not found
        libQt5Core.so.5 => not found
        libQt5Core.so.5 => not found
        libQt5Core.so.5 => not found
        libQt5Core.so.5 => not found
        libQt5Core.so.5 => not found
        libQt5Core.so.5 => not found
        libQt5Core.so.5 => not found
        libQt5Core.so.5 => not found
        libQt5Core.so.5 => not found
        libQt5Core.so.5 => not found
        libQt5Core.so.5 => not found
        libQt5Core.so.5 => not found
        libQt5Core.so.5 => not found
```

### Steps to reproduce

```
$  zeal
zeal: error while loading shared libraries: libQt5Core.so.5: cannot open shared object file: No such file or directory
```

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
 nix-shell -p nix-info --run 'nix-info -m'
 - system: `"x86_64-linux"`
 - host os: `Linux 3.16.0-5-amd64, Debian GNU/Linux, 8 (jessie)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(walter): `"nixpkgs-18.03pre128057.33cfad9a111"`
 - channels(root): `"nixpkgs-18.03pre114620.6f6a7aae8f"`
 - channels(go): `"nixpkgs-17.03pre97504.3e92b56"`
 - nixpkgs: `/home/walter/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35031
