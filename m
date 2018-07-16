From: "typetetris" <typetetris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.gi-gtk doesn't seem to build documentation for the generated bindings
Date: Mon, 16 Jul 2018 20:17:05 +0000
Message-ID: <43640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43640
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
`haskellPackages.gi-gtk` doesn't seem to build documentation for the generated bindings.

Neither the store path of the package contains any .html files nor does `ghcWithHoogle` allow
hoogle to pick up some function from the generated bindings.

### Steps to reproduce
`nix-shell -p 'haskellPackages.ghcWithHoogle(p: [p.gi-gtk])'` and in the nix-shell start hoogle
via `hoogle server` and search for example for gi-gtk. Nothing shows up.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

system: "x86_64-linux", multi-user?: yes, version: nix-env (Nix) 2.0.4, channels(root): "nixos-unstable-18.09pre145679.dae9cf6106d, nixos-18.03.132865.411cc559c05", channels(erwonix): "", channels(typetetris): "", nixpkgs: /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs

I tried with nixos-unstable.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43640
