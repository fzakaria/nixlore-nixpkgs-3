From: "chrisfair" <chrisfair@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] wscreensavers: init at 1.2.3
Date: Sat, 19 Dec 2026 14:41:47 +0000
Message-ID: <604684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604684
X-GitHub-Login: chrisfair
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Adds `wscreensavers` (v1.2.3), a Wayland screensaver, live desktop wallpaper, and PAM lock screen built with Wails v3, GTK3, WebKitGTK 4.1, and `gtk-layer-shell`.

Homepage: https://github.com/chrisfair/wscreensavers

Two commits:
1. `maintainers: add chrisfair`
2. `wscreensavers: init at 1.2.3`

Notes:
- Builds the Vite frontend offline via `buildNpmPackage` and embeds it into the Go binary via `buildGoModule` with `wrapGAppsHook3`.
- Relaxes `go 1.27.5` to `go 1.27.0` in `postPatch` because `pkgs.go_1_27` is currently `1.27.4` on `master`.
- Unit tests are skipped in `doCheck` because they require GTK/display tooling unavailable in the build sandbox.
- Verified this exact `package.nix` expression (with `fetchFromGitHub`, `npmDepsHash`, and `vendorHash`) builds cleanly on `x86_64-linux` against `nixos-unstable` in GitHub Actions (https://github.com/chrisfair/wscreensavers/actions/runs/50499954907).
- I am upstream author and maintainer.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/604684
base-commit: 5698161f932b4ca48e5e13d737befded12e5910a
