From: "cwelik67" <cwelik67@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pelikan-na-rowerze: init at 0.1.0
Date: Fri, 25 Dec 2026 01:14:38 +0000
Message-ID: <607098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607098
X-GitHub-Login: cwelik67
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225011438.Aq0ALNEIkZi64R3i9ylep1J50EtD1XX8I_bde95j5a8@z>

## Description

Adds `pelikan-na-rowerze`, a small SDL3 program that renders a hand-written SVG illustration of a pelican riding a bicycle.

The renderer is implemented from scratch in C on top of SDL3 (no SVG library): it parses the `rect`, `circle`, `ellipse`, `polygon`, `line` and `path` (M/L/Z) elements used by the bundled artwork and draws them with SDL3 primitives. It also supports a headless `--screenshot` mode, which was used to verify rendering.

## Changes

- `pkgs/by-name/pe/pelikan-na-rowerze/package.nix`: new package, version 0.1.0 from the upstream `v0.1.0` tag
- Installs the binary, the bundled SVG artwork, a scalable icon and a desktop entry

## Testing

- Built successfully with the upstream flake (`nix build .#pelikan-na-rowerze`, x86_64-linux)
- Ran headless: `pelikan-na-rowerze assets/pelikan.svg --screenshot pelikan.bmp` and verified the rendered output
- `--help` output verified

Upstream: https://github.com/cwelik67/pelikan-na-rowerze

---
GitHub: https://github.com/NixOS/nixpkgs/pull/607098
base-commit: 9e4891880d2370e659509e32c8e5c2295bc96e22
