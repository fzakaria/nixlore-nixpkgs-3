From: "juselius" <juselius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Upgrade to 18.03pre120540.b8f7027360 breaks Xorg under VirtualBox
Date: Tue, 21 Nov 2017 09:22:00 +0000
Message-ID: <31889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31889
X-GitHub-Login: juselius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Upgrading from 18.03pre120398.aeff3080d0 to 18.03pre120540.b8f7027360 breaks X11 when running under VirtualBox. X11 fails to load the vboxvideo module due to mismatching ABI major versions:
```
Nov 21 09:25:31 curry display-manager[1010]: (EE) vboxvideo: module ABI major version (20) doesn't match the server's version (23)
Nov 21 09:25:31 curry display-manager[1010]: (II) UnloadModule: "vboxvideo"
Nov 21 09:25:31 curry display-manager[1010]: (II) Unloading vboxvideo
Nov 21 09:25:31 curry display-manager[1010]: (EE) Failed to load module "vboxvideo" (module requirement mismatch, 0)
```

### Steps to reproduce
1. Run NixOS unstable under (64bit) VirtualBox 5.2 (or 5.1.3) on Windows 1709
2. ``$ sudo nixos-rebuild switch --upgrade``
3. reboot
4. X11 fails to start

## Technical details
(This is the current _working_ system, after the rollback from 18.03pre120540.b8f7027360)

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.61, NixOS, 18.03pre120398.aeff3080d0 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-18.03pre120540.b8f7027360"`
 - channels(jonas): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31889
