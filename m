From: "PatrickShaw" <PatrickShaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/etc: Deterministic NixOS rw-etc mount ordering
Date: Sun, 04 Oct 2026 11:50:55 +0000
Message-ID: <570131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570131
X-GitHub-Login: PatrickShaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261004115055.T4k0Y9xbR_0SM2my1_1zgRzQHwpIiFIN2diFXY258RI@z>

**TL;DR:** The PR forces deterministic ordering between rw-etc and /rw-etc

## Context

My `/` is on tmpfs. Historically, I've kept the entire /etc folder on persistent storage via a bind mount to a persisted location (/etc -> /persist/etc). This doesn't work with `system.etc.overlay` since it requires it's own mount on /etc to work, locking you out completely from your machine, almost identically to #319524 

## Fix

The fix, I've found, is to persist `.rw-etc` instead which seems to be where mutable files go. However, I can see that ATM the `rw-etc` unit relies on `/` only for ordering. This won't work properly if you have `/.rw-etc` as a separate mount which is required for those follow an root level 'impermanence' setup like myself since there's technically nothing stopping rw-etc running before the /.rw-etc mount gets created first. Thus, I've added it to the `RequiresMountsFor`

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/570131
base-commit: 7213b711b5b808647d927611d695c4258316b8d4
