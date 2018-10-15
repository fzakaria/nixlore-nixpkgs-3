From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: FreeCAD narrowly misses the path of its help database
Date: Mon, 15 Oct 2018 05:34:20 +0000
Message-ID: <48448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48448
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

FreeCAD can't find its "help files", which it expects to be at the path `/nix/store/…-freecad-0.17/doc/freecad.qhc`. However, there is an SQLite database at the path `/nix/store/…-freecad-0.17/share/doc/freecad.qhc`, which I assume is the file FreeCAD wants.

(Edit: The correct path is `…/share/doc/freecad.qhc`, not `…/store/doc/freecad.qhc`.)

### Steps to reproduce

In FreeCAD, open the "Help" menu and select "Help". A message box should appear, saying "FreeCAD help files not found [...]".

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.59, NixOS, 19.03pre155123.32bcd72bf28 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-19.03pre155123.32bcd72bf28"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48448
