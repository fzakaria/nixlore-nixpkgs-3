From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hwdb fails to build during nixos-rebuild on 17.09 channel
Date: Thu, 15 Feb 2018 21:43:34 +0000
Message-ID: <35020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35020
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I currently can't build the current nixos 17.09 channel after and on commit b81861f9fafeaf712802fa047b11e73f942c5c28. That commit belongs to issue #34786.

Error messages at the end of nixos-rebuild:

```
patching /nix/store/ndlwxwyjkcdh5wp9xz59i81plqxkfwn5-extra-utils/bin/kmod...
patching /nix/store/ndlwxwyjkcdh5wp9xz59i81plqxkfwn5-extra-utils/bin/e2fsck...
patching /nix/store/ndlwxwyjkcdh5wp9xz59i81plqxkfwn5-extra-utils/bin/tune2fs...
patching /nix/store/ndlwxwyjkcdh5wp9xz59i81plqxkfwn5-extra-utils/bin/btrfs...
patching /nix/store/ndlwxwyjkcdh5wp9xz59i81plqxkfwn5-extra-utils/bin/cryptsetup...
testing patched programs...
hello world
/build/.attr-0: line 113: /nix/store/ndlwxwyjkcdh5wp9xz59i81plqxkfwn5-extra-utils/bin/udevadm: cannot execute binary file: Exec format error
builder for '/nix/store/w7pbndgwj6xr3szaifyqq9ym4y5nbjw2-extra-utils.drv' failed with exit code 126
cannot build derivation '/nix/store/99fi6dqvr6lxdvj307kzm7igz55x1j1h-udev-rules.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ykah3cq9fv8h7yxxgzkc4xs8rn09206x-stage-1-init.sh.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/71wc3jpp6h8dm8y3l90888zc3vayn0aq-initrd.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/60zj16rpk4kplijmximncy8rv0f8lnx0-nixos-system-grable-17.09.git.c831224.drv': 2 dependencies couldn't be built
error: build of '/nix/store/60zj16rpk4kplijmximncy8rv0f8lnx0-nixos-system-grable-17.09.git.c831224.drv' failed
```

### Steps to reproduce

I don't have a minimal working example, but my config is available at https://github.com/Moredread/nixos-config with the machine config in `machines/grable.nix`

Building that on the 17.09 fails.

## Technical details

 - system: `"86_64-linux"`
 - host os: `Linux 4.15.0, NixOS, 17.09.2905.c1d9aff56e0 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.12pre5873_b76e282d`
 - channels(root): `"nixos-17.09, nixos-unstable-18.03pre126729.2e4aded3669"`
 - channels(addy): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35020
