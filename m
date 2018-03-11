From: "nioncode" <nioncode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: materia-theme: check boxes broken (at least in Firefox)
Date: Sun, 11 Mar 2018 20:11:33 +0000
Message-ID: <36827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36827
X-GitHub-Login: nioncode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Check boxes don't get rendered correctly. In the screenshot 'NixOS' was checked, all others unchecked, but you can not see any differences.

![37253415-bf97228c-2531-11e8-9b35-648368499fdb](https://user-images.githubusercontent.com/3159451/37257845-cd20146c-256e-11e8-9f7d-be2bd5e40684.png)

The issue came up before on the project's repo (https://github.com/nana-4/materia-theme/issues/182) and was caused by wrong permissions apparently.
I could not reproduce the issue on Arch Linux, so I suspect something going wrong with the packaging of nix. Other themes like arc or numix work without this issue and have similar package definitions though.
The suggested workaround in the original issue `cp -r /nix/store/*-materia-theme-*/share/themes/Materia* ~/.themes` works for me as well, but I'd rather have the theme installed in the nix-store.

/cc @Mounium 

### Steps to reproduce
1. `nix-env -i materia-theme firefox`
2. Open Firefox.
3. Visit a page with check boxes (basically any PR here).

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.86, NixOS, 17.09.3146.084445b8f38 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-unstable-18.03pre130932.cc4677c36ee, nixos-17.09.3146.084445b8f38"`
 - channels(nion): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36827
