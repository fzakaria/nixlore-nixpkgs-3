From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: darwin: installing tmsu fails because of fuse buildInput
Date: Mon, 05 Mar 2018 15:53:26 +0000
Message-ID: <36346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36346
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I cannot install tmsu on macOS using `nix-env -iA latest.tmsu`:
```sh
installing 'tmsu-0.7.0'
error: Package ‘fuse-2.9.7’ in /nix/store/p0ww35zx7jacxpsly5dxrz8r547krxsk-latest/latest/pkgs/os-specific/linux/fuse/common.nix:77 is not supported on ‘x86_64-darwin’, refusing to evaluate.
```
I'd guess because `buildInputs` specifies fuse, while `platforms` indicates `all`:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/filesystems/tmsu/default.nix#L59

## Technical details

 - system: `"x86_64-darwin"`
 - host os: `Darwin 17.4.0, macOS 10.13.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixpkgs-18.03pre129212.098c7f3d945"`
 - channels(efx): `"nixpkgs-latest, latest"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36346
