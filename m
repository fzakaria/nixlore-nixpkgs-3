From: "Lillecarl" <Lillecarl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.libtmux: disable tests failing on darwin
Date: Wed, 16 Dec 2026 12:39:54 +0000
Message-ID: <603184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603184
X-GitHub-Login: Lillecarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Description of changes

libtmux 0.70.0 fails four tests on `aarch64-darwin`, so the package (and its dependent `tmuxp`) does not build there. cache.nixos.org has no darwin build of it either.

- Three tests create unix sockets under the build directory (`/nix/var/nix/buildes/nix-<id>/pytest-of-<user>/...`). Wait, fix typo below.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/603184
base-commit: 7fd7a0cce80298cc4499caa744093f94ccd30bee
