From: "user318" <user318@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: twinkle installation fails because of libzrtpcpp
Date: Tue, 19 Aug 2014 12:22:48 +0000
Message-ID: <3673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3673
X-GitHub-Login: user318
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I trying to install twinkle, I recieve such error:

```
[user@nixos:~]$ nix-env -iA --show-trace nixos.pkgs.twinkle
installing `twinkle-1.4.2'
error: while evaluating the attribute `nativeBuildInputs' of the derivation `twinkle-1.4.2' at /nix/store/3aywb8s7djhpwxhg31p03za5v7l0qr8g-nixos-14.10pre46983.c346d22/nixos/nixpkgs/pkgs/applications/networking/instant-messengers/twinkle/default.nix:6:3:
while evaluating `callPackageWith' at /nix/store/3aywb8s7djhpwxhg31p03za5v7l0qr8g-nixos-14.10pre46983.c346d22/nixos/nixpkgs/lib/customisation.nix:95:35, called from /nix/store/3aywb8s7djhpwxhg31p03za5v7l0qr8g-nixos-14.10pre46983.c346d22/nixos/nixpkgs/pkgs/top-level/all-packages.nix:5617:20:
while evaluating `makeOverridable' at /nix/store/3aywb8s7djhpwxhg31p03za5v7l0qr8g-nixos-14.10pre46983.c346d22/nixos/nixpkgs/lib/customisation.nix:56:24, called from /nix/store/3aywb8s7djhpwxhg31p03za5v7l0qr8g-nixos-14.10pre46983.c346d22/nixos/nixpkgs/lib/customisation.nix:97:5:
while evaluating anonymous function at /nix/store/3aywb8s7djhpwxhg31p03za5v7l0qr8g-nixos-14.10pre46983.c346d22/nixos/nixpkgs/pkgs/development/libraries/libzrtpcpp/1.6.nix:1:1, called from /nix/store/3aywb8s7djhpwxhg31p03za5v7l0qr8g-nixos-14.10pre46983.c346d22/nixos/nixpkgs/lib/customisation.nix:58:12:
while evaluating `mkDerivation' at /nix/store/3aywb8s7djhpwxhg31p03za5v7l0qr8g-nixos-14.10pre46983.c346d22/nixos/nixpkgs/pkgs/stdenv/generic/default.nix:68:22, called from /nix/store/3aywb8s7djhpwxhg31p03za5v7l0qr8g-nixos-14.10pre46983.c346d22/nixos/nixpkgs/pkgs/development/libraries/libzrtpcpp/1.6.nix:3:1:
you can't use package ‘libzrtpcpp-1.6.0’ in ‘/nix/store/3aywb8s7djhpwxhg31p03za5v7l0qr8g-nixos-14.10pre46983.c346d22/nixos/nixpkgs/pkgs/development/libraries/libzrtpcpp/1.6.nix:14’ because it has been marked as broken
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3673
