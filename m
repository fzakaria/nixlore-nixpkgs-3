From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] esel: init at 0-unstable-2026-12-29
Date: Thu, 31 Dec 2026 12:09:57 +0000
Message-ID: <609801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609801
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231120957.ZDNK-CqZvsLl_KqMF6Nu-n48V9p6ZZazUXumpPahCsw@z>

Add esel package, NixOS module, and NixOS test.

- `pkgs/by-name/es/esel/package.nix`
- `nixos/modules/services/web-apps/esel.nix`
- `nixos/tests/web-apps/esel.nix`

Blockers:
- Source is local path `/home/onny/projects/esel-next` because upstream repo is private; CI will not build until public and switched to `fetchFromGitHub`.
- No root LICENSE file; `meta.license = mit` is a placeholder.
- TimescaleDB is unfree; module requires `nixpkgs.config.allowUnfree = true`.

Tested:
- `nix-build --no-out-link -E '(import ./. {}).esel'`
- `nix-build --no-out-link -E '(import ./. {}).nixosTests.esel'`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/609801
base-commit: 184bd7b701f57d79037cbd7654bd8b196e49ed12
