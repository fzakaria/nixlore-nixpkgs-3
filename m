From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: smartgithg: install_freedesktop_items.sh: Permission denied
Date: Tue, 05 Mar 2019 11:48:18 +0000
Message-ID: <56878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56878
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The same build worked before. Now the bundled script is not executable. I would know a workaround, but I would like to know why it stopped working.

I will try to bisect it when I have time today

### Steps to reproduce

1. Checkout master branch of nixpkgs
2. Try to build `smartgithg`
```
nix-build /path/to/nixpkgs -A smartgithg --arg config '{ allowUnfree = true; }'
...
/nix/store/63karsgdg7fm3q0if4zfd7apbd8ac1ci-stdenv-linux/setup: line 1299: /nix/store/kzlgjv3xscc9g6ix38lflh1gz6hghvhn-install_freedesktop_items.sh: Permission denied
builder for '/nix/store/49f6csj2dyasslg9fxrkb2slpf1ay8xc-smartgithg-18.2.4.drv' failed with exit code 126
error: build of '/nix/store/49f6csj2dyasslg9fxrkb2slpf1ay8xc-smartgithg-18.2.4.drv' failed
```
The script is executable:
```
ls -l ./pkgs/applications/version-management/smartgithg
total 8
-rw-r--r-- 1 bara bara 1910 Mar  5 10:40 default.nix
-rwxr-xr-x 1 bara bara  524 Mar  5 10:40 install_freedesktop_items.sh
```

The stored file isn't
```
ls -l /nix/store/kzlgjv3xscc9g6ix38lflh1gz6hghvhn-install_freedesktop_items.sh
-r--r--r-- 1 root root 582 Jan  1  1970 /nix/store/kzlgjv3xscc9g6ix38lflh1gz6hghvhn-install_freedesktop_items.sh
```

The file is added like this
```
    install_freedesktop_items = substituteAll {
      inherit (stdenv) shell;
      src = ./install_freedesktop_items.sh;
    };

```
and then referenced in the build script
```
    ${install_freedesktop_items} "${pkg_path}/bin" "$out"
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.20.7, NixOS, 19.03pre169108.36f31600749 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(bara): `""`
 - channels(root): `"nixos-19.03pre169108.36f31600749, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56878
