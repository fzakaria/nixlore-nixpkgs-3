From: "aviraL27" <aviraL27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] libredb-studio: init at 2.4.0
Date: Thu, 17 Dec 2026 13:43:55 +0000
Message-ID: <603774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603774
X-GitHub-Login: aviraL27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217134355.hNEboKliNjuXStWCf7S4XobBzCoAI6CpbfFBnifxeD4@z>

LibreDB Studio is a web-based database IDE. This PR adds version 2.3.0 so it can be run with `nix run nixpkgs#libredb-studio`. Homepage: <https://libredb.org>

I packaged the upstream release tarballs instead of building from source. Upstream ships a Bun lockfile, so a source build would mean maintaining a second lockfile and handling native dependencies in the Nix sandbox. The discussion is in [LibreDB issue #970](https://github.com/libredb/libredb-studio/issues/970) and [nixpkgs issue #255890](https://github.com/NixOS/nixpkgs/issues/255890).

The package runs the release payload with nixpkgs Node.js 24. The upstream launcher listens on loopback by default and stores first-run credentials in the user's XDG state directory. The derivation keeps the provider files unmodified, because Studio verifies their digests.

AI disclosure: I used Codex GPT-6 to help with packaging and verification. I reviewed the diff myself.

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux (WSL2, sandbox enabled)
  - [x] aarch64-linux (QEMU emulation, sandbox enabled)
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
    - Server starts on both architectures, first-run credentials are saved outside the Nix store, and login works.
    - SQLite and DuckDB queries pass on both architectures. Schema listing was verified for SQLite on both.
    - `better-sqlite3` loads on both, with no `PROVIDER_DIGEST_MISMATCH` in the startup logs.
    - A live PostgreSQL query and schema listing also pass on x86_64.
  - [x] Ran `nixpkgs-review` on the staged changes (`nixpkgs-review wip --staged`) before opening this PR. One package built on each Linux architecture. Report below.
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

nixpkgs-review report
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review --package libredb-studio`

---
### `x86_64-linux`

  ✅ 1 package built:

- libredb-studio

---
### `aarch64-linux`

  ✅ 1 package built:

- libredb-studio

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/603774
base-commit: 8ff9574f368b9040d01fb749c16fa7709bf85c0d
