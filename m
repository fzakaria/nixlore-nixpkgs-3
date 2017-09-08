From: "lluchs" <lluchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nautilus/pcmanfm without DE can't use GVFS
Date: Fri, 08 Sep 2017 22:09:30 +0000
Message-ID: <29137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29137
X-GitHub-Login: lluchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

If you install just nautilus/pcmanfm/probably others without a full DE, auto-mounting via GVFS doesn't work.

### Steps to reproduce

1. Enable gvfs and udisks2 services (`services.{gnome3.gvfs,udisks2}.enable = true;`)
2. Install nautilus or pcmanfm
3. Insert a removable device
4. Notice that the device doesn't show up in the file manager

## Technical details

The file managers need the environment variable `GIO_EXTRA_MODULES` to include `${pkgs.gvfs}/lib/gio/modules` for gvfs integration. This variable is set correctly only if you get the full desktop environment:

 https://github.com/NixOS/nixpkgs/blob/2e7105467b22292eca1fc37c2c8019e6aacc7051/nixos/modules/services/x11/desktop-managers/lxqt.nix#L62
https://github.com/NixOS/nixpkgs/blob/710973e354cc0f1c18a2d201f631d54420c6084a/nixos/modules/services/x11/desktop-managers/xfce.nix#L126
https://github.com/NixOS/nixpkgs/blob/bd545892332ede39cd5c1c0ba26e7101b0d2c971/nixos/modules/services/x11/desktop-managers/gnome3.nix#L181

* System: NixOS unstable 
* Sandboxing enabled: no

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29137
