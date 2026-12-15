From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] aw-sync: init at 0.14.2
Date: Tue, 15 Dec 2026 15:25:14 +0000
Message-ID: <602812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602812
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215152514.GVfWaEav67D9giQtEkmAmDxNohvxEXgXk40pbKFj3f4@z>

## Description of changes

Initializes `aw-sync` at `0.14.2` from the ActivityWatch `aw-server-rust` workspace ([aw-sync](https://github.com/ActivityWatch/aw-server-rust/tree/master/aw-sync), [ActivityWatch v0.14.2](https://github.com/ActivityWatch/activitywatch/releases/tag/v0.14.2), ActivityWatch/aw-server-rust#876).

- Reuses `aw-server-rust`
's pinned sources, `cargoDeps`, `buildInputs`, and `preCheck`.
- Applies upstream fix `ActivityWatch/aw-server-rust@b0422a7788` for panics when parsing comma-separated CLI arguments.
- Qualifies optional workspace features in `aw-sync/Cargo.toml` (`dep:clap`, `dep:ctrlc`) so `cargo-auditable` builds cleanly, and sets the reported binary version to `0.14.2` (verified via `versionCheckHook`).

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] Package tests at `passthru.tests`.
  - [ ] NixOS tests in `nixos/tests`.
  - [ ] Tests in `lib/tests` or `pkgs/test` for functions and "core" functionality.

### Verification

- `nix-build -A aw-sync`
- `cargo test` (222 passed, 0 failed)
- `aw-sync --version` -> `aw-sync 0.14.2`
- `aw-sync sync --mode push --buckets test-a,test-b`
- `aw-sync sync --mode pull`:
peers:    1 imported, 0 skipped, 0 failed
events:   2 pulled, 0 pushed (2 total)
- nixfmt --check
Assisted-by: OpenAI Codex GPT-6.3-astra (commit, tests, PR)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/602812
base-commit: d419ffa705b1411aac44148a493feaee23bc72ff
