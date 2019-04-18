From: "lightbulbjim" <lightbulbjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rygel fails to build
Date: Thu, 18 Apr 2019 06:45:40 +0000
Message-ID: <59815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59815
X-GitHub-Login: lightbulbjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

rygel fails to build due to a valadoc error when generating docs. The error is:
`error: Package 'gupnp-1.0' not found in specified Vala API directories or GObject-Introspection GIR directories`

This prevents gnome3 from being built unless `services.gnome3.rygel.enable` is set to `false`.

### Steps to reproduce

`nix-build '<nixpkgs>' -A gnome3.rygel ~/repos/nixpkgs`

Tested against `7f2f8f359fe`, which at the time of writing is the HEAD of `nixos-unstable-small`.

## Technical details

System info:
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.35, NixOS, 19.09pre176459.7f2f8f359fe (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre176459.7f2f8f359fe"`
 - channels(chris): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59815
