From: "rachalaraj" <rachalaraj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nix-software-center: init at 0.5.1
Date: Mon, 28 Dec 2026 11:53:52 +0000
Message-ID: <608437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608437
X-GitHub-Login: rachalaraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228115352.5eZJ17yO9410j5aBlvZ4s-ErRRXDW1ivnpEUB1PRWUg@z>

Adds `nix-software-center` (xinux-org/software-center) and its AppStream metadata dependency `nixos-appstream-data`.

- `nixos-appstream-data`: AppStream metadata and icons generated from the `update-icons` branch of `bahrom04-lab/nixos-appstream-data-fork`, which is the data source used by the upstream Nix Software Center flake.
- `nix-software-center`: GTK4/libadwaita software center, built with Meson and Cargo. The AppStream data is referenced directly from `nixos-appstream-data` instead of being copied into the output. The application wrapper provides `gtk3` (`gtk-launch`), `sqlite`, and `gnome-console` on `PATH`, and the Polkit policy points to `nsc-helper` in `$out/libexec`. A small patch fixes the appstream validation flag for appstream 1.2 (`--no-net` instead of `--nonet`) so the test suite passes.

Testing:
- `nix-build -A nix-software-center -A nixos-appstream-data`
- Meson checks (enabled with `doCheck`): `validate-desktop`, `validate-gschema`, and `validate-appdata` all pass
- `nix-build -A nixos-appstream-data --check`
- `./ci/nixpkgs-vet.sh master`

cc @bahrom04

---
GitHub: https://github.com/NixOS/nixpkgs/pull/608437
base-commit: d61c38ca78125d3ac1fbe3367852ddf0bc3bb0c4
