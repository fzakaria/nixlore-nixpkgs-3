From: "YordiLorenzo" <YordiLorenzo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] hbkit: init at 0.5.4
Date: Fri, 07 Aug 2026 16:03:03 +0000
Message-ID: <550225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550225
X-GitHub-Login: YordiLorenzo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260807160303.csJpvFycSfnPYZx4kyIJHXoNQJXAk9vApMB1e53W54w@z>

## Description

`hbkit` recovers files from Synology Hyper Backup (`.hbk`) archives without a NAS or any Synology software. The on-disk format was reverse engineered and is [documented in the repo](https://github.com/YordiLorenzo/hbkit/blob/main/FORMAT.md); extraction verifies every chunk against the MD5/CRC32 stored in the archive itself, so a successful restore is byte-exact rather than merely the right length. Client-side encrypted archives are supported. It ships a CLI (`hbk`) and a Textual TUI (`hbk-tui`).

Upstream is MIT, has CI across Linux, macOS and Windows on Python 3.10–3.13, and I am the author.

### Note on `HBK_LZ4`

hbkit `dlopen()`s `liblz4` rather than linking it. There is no default library search path in a Nix build, so `HBK_LZ4` is set to the store path explicitly. Without it the package builds and imports fine and only fails the first time someone extracts a file. `preCheck` sets the same path, so the tests that extract from synthetic archives run instead of skipping.

## Things done

- Built on platform(s): **x86_64-linux** (0.5.4, `nixos/nix` container, on top of master `3289259a0`); **aarch64-linux** (0.5.1); **aarch64-darwin** (0.4.3, earlier)
- Built with `nix-build -A hbkit` from this branch
- `nixfmt` clean on both changed files
- Tests run in `pytestCheckPhase`: 156 passed, 12 skipped (the skipped ones need a real backup archive or Windows)
- Ran the built `hbk` (0.5.1) against a real 11-version encrypted `.hbk` archive: `hbk versions` lists all 11, and `hbk verify` checked every file of a chosen version chunk by chunk
- `pythonImportsCheck` passes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/550225
base-commit: 93e6405dc6bf1b9fe12083eadfc1a7ed986b48e3
