From: "shreyanshk" <shreyanshk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VirtualBox host extension broken on NixOS 18.09
Date: Thu, 11 Oct 2018 09:45:11 +0000
Message-ID: <48202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48202
X-GitHub-Login: shreyanshk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
VirtualBox host extensions are not installed (as visible in VBox's preferences > extension) even after having
```
virtualisation.virtualbox.host.enable = true;
nixpkgs.config.virtualbox.enableExtensionPack = true;
```
in configuration.nix file.
It used to work on NixOS 18.03

### Steps to reproduce
Install NixOS 18.03 and then switch to NixOS 18.09

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.74, NixOS, 18.09.810.59fe4c7f17a (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(root): `"nixos-18.09.810.59fe4c7f17a"`
 - channels(shreyansh): `"nixuns-19.03pre154487.0a7e258012b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48202
