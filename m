From: "s9gf4ult" <s9gf4ult@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: amdgpu driver failed to initialize
Date: Mon, 17 Dec 2018 09:24:43 +0000
Message-ID: <52430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52430
X-GitHub-Login: s9gf4ult
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Module `amdgpu` is loaded but not used. `lsmod` shows 

```
amdgpu 0
```

module can be loaded and unloaded. 2 monitors configuration not works. Consoles from 1 to 6 are empty, only 7 console with X is active.

### Steps to reproduce

1. Updated system from `18.09.1571.7795a7ad5f0 (Jellyfish)` to `18.09.1676.7e88992a8c7 (Jellyfish)`
2. Reboot to new system
3. Driver not initialized. 2 monitors configuration not works. Consoles from 1 to 6 are empty, only 7 console with X is active.

No hardware configuration was changed in `/etc/nixos/`, only added some software to list of packages.

## Technical details

This is working configuration

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.86, NixOS, 18.09.1571.7795a7ad5f0 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1676.7e88992a8c7"`
 - channels(razor): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

To get broken one I need to reboot

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52430
