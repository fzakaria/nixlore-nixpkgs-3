From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] esel: init at 0-unstable-2026-12-29
Date: Thu, 31 Dec 2026 12:09:57 +0000
Message-ID: <609801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609801
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Add the `esel` bike-sharing platform from `esel-ac/esel-next`:

- `pkgs/by-name/es/esel/package.nix`: Remix/Node backend built with pnpm, with sharp compiled against system libvips.
- `nixos/modules/services/web-apps/esel.nix`: NixOS module with local PostgreSQL/PostGIS/TimescaleDB setup, automatic migrations, writable data directory with static asset symlinks, and systemd hardening.
- `nixos/tests/web-apps/esel.nix`: NixOS test covering extensions/migrations, TimescaleDB hypertable, `/health`, and the GBFS feed.

## Notes / blockers

- The upstream repository `esel-ac/esel-next` is currently private, so the package currently references the local checkout at `/home/onny/projects/esel-next` instead of fetching from GitHub. This will not build on Nixpkgs CI until the source is public and switched to `fetchFromGitHub`.
- The repository has no root license file; `meta.license` is set to MIT as a placeholder assumption. Only `packages/db/package.json` declares `ISC`.
- TimescaleDB is unfree; the module documents setting `nixpkgs.config.allowUnfree = true`, and the test does so.

## Testing

- `nix-build --no-out-link -E '(import ./. {}).esel'`
- `nix-build --no-out-link -E '(import ./. {}).nixosTests.esel'`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/609801
base-commit: cf81e63ac4f168ee9653d8fbf33ed6e087497bfe
