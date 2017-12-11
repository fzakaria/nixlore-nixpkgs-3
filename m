From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hide boot messages when plymouth is enabled
Date: Mon, 11 Dec 2017 05:52:05 +0000
Message-ID: <32556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32556
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Plymouth is used to prevent boot messages from being displayed. That does not work completely.

/cc @abbradar @michaelpj

### Steps to reproduce

NixOS system with Grub 2 and Xfce.

1. `boot.plymouth.enable = true;`
1. `nixos-rebuild switch`
1. `reboot`
3. you still get these messages

![virtualbox_nixos_11_12_2017_06_02_11](https://user-images.githubusercontent.com/91113/33817108-f664e8e8-de3d-11e7-8259-eed1a4c5500e.png)

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.66, NixOS, 17.09.2281.b4a0c011e81 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.15`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32556
