From: "fikovnik" <fikovnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dropbox crashes some time after syncing files
Date: Wed, 22 Nov 2017 09:28:25 +0000
Message-ID: <31929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31929
X-GitHub-Login: fikovnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Dropbox crashes some time after it synced files with the following error message:

```
IOError: zipimport: can not open file /home/krikava/.dropbox-dist/dropbox-lnx.x86_64-39.4.49/python-packages-27.zip
```

### Steps to reproduce

1. Install dropbox (used the version in master because of #31741)
2. Link your account
3. Wait for it to crash

## Technical details

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.63, NixOS, 17.09.2138.48bf1f43cd (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(krikava): `"unstable-18.03pre120540.b8f7027360"`
 - channels(root): `"nixos-17.09.2138.48bf1f43cd"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31929
