From: "NathanielHill" <NathanielHill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot nixos-install using other channels
Date: Thu, 22 Feb 2018 20:26:57 +0000
Message-ID: <35362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35362
X-GitHub-Login: NathanielHill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When I try to install a new system with a `configuration.nix` that references another channel nixos-install fails, even when I pass the location explicitly.

### Steps to reproduce

If `configuration.nix` contains for example:
```
# Allows us to use packages from unstable channel
nixpkgs.config = {
  allowUnfree = true;
  packageOverrides = pkgs: {
    unstable = import <nixos-unstable> {
      config = config.nixpkgs.config;
    };
  };
};
```
Then I get:
```
[root@nixos:~]# nix-channel --add https://nixos.org/channels/nixos-unstable nixos-unstable

[root@nixos:~]# nixos-install
error: file ‘nixos-unstable’ was not found in the Nix search path (add it using $NIX_PATH or -I), at /mnt/etc/nixos/configuration.nix:17:25
(use ‘--show-trace’ to show detailed location information)

[root@nixos:~]# 
```
Trying with `-I` options:
```
[root@nixos:~]# nix-channel --add https://nixos.org/channels/nixos-unstable nixos-unstable

[root@nixos:~]# nixos-install -I nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixos-unstable.nixpkgs
error: file ‘nixos-unstable’ was not found in the Nix search path (add it using $NIX_PATH or -I), at /mnt/etc/nixos/configuration.nix:17:25
(use ‘--show-trace’ to show detailed location information)

[root@nixos:~]# 
```
And even:
```
[root@nixos:~]# nix-channel --add https://nixos.org/channels/nixos-unstable nixos-unstable

[root@nixos:~]# export NIX_PATH="nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixos-unstable/nixpkgs:nixos-config=/etc/nixos/configuration.nix:/nix/var/nix/profiles/per-user/root/channels/"

[root@nixos:~]# nixos-install -I nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixos-unstable/nixpkgs
error: file ‘nixos-unstable’ was not found in the Nix search path (add it using $NIX_PATH or -I), at /mnt/etc/nixos/configuration.nix:17:25
(use ‘--show-trace’ to show detailed location information)

[root@nixos:~]# 
```
## Technical details

- system: `"x86_64-linux"`
 - host os: `Linux 4.9.80, NixOS, 17.09.3008.c831224528c (Hummingbird)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-unstable-18.03pre128553.8b1cf100cd8, nixos-17.09.3031.d09e425aea3"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35362
