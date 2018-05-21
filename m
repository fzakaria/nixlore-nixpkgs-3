From: "olejorgenb" <olejorgenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome-terminal: new windows doesn't inherit working directory of current terminal
Date: Mon, 21 May 2018 12:02:39 +0000
Message-ID: <40878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40878
X-GitHub-Login: olejorgenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

- Open a gnome-terminal and go to any directory other than $HOME. 
- Right-click in the terminal and click "New Terminal"

A new terminal opens, but the current directory is $HOME.

This has probably always been like this in NixOS. On traditionally systems [vte.sh](https://git.gnome.org/browse/vte/tree/src/vte.sh) is sourced  which exposes the shell $PWD to the terminal.

In NixOS that file lies "dormant" in the store: `/nix/store/*-vte-0.52*/etc/profile.d/vte.sh`

Users can workaround this by manually sourcing the file: `source /nix/store/*-vte-0.52*/etc/profile.d/vte.sh` (probably best to pick the one in gnome-terminal's clousure)

## Technical details

- system: `"x86_64-linux"`
 - host os: `Linux 4.14.41, NixOS, 18.09.git.beef7ae (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.2`
 - channels(ole): `"unstable-18.09pre133621.56fb68dcef4"`
 - channels(root): `"nixos-18.03.132405.ee80654b526, oldnixos-16.09.1943.25f4906da6"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

Gnome installed by `  services.xserver.desktopManager.gnome3.enable = true;`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40878
