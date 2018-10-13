From: "chisui" <chisui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `vulkan-loader` doesn't build and breaks nixos-19.03pre155110.60ae563293e
Date: Sat, 13 Oct 2018 09:33:18 +0000
Message-ID: <48311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48311
X-GitHub-Login: chisui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On the current `nixos-unstable-small` channel `vulkan-loader` doesn't build because of an assertion error. This prevents system upgrades altogether.

### Steps to reproduce

On the current `nixos-unstable-small` channel

```sh
$ sudo -i nixos-rebuild switch --upgrade
unpacking channels...
building Nix...
building the system configuration...
error: assertion failed at /nix/store/xlmja9agydii8nazmp5c9n40573kdpys-nixos-19.03pre155260.276b99a847e/nixos/pkgs/development/libraries/vulkan-loader/default.nix:4:1
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.75, NixOS, 19.03pre155110.60ae563293e (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(chisui): `""`
 - channels(root): `"nixos-19.03pre155260.276b99a847e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48311
