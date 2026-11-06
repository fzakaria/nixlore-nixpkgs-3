From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] surrealdb: 3.0.0 -> 3.3.5; surrealdb-surrealkv: 3.0.0 -> 4.0.0
Date: Fri, 06 Nov 2026 22:18:38 +0000
Message-ID: <584181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584181
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261106221838.hUHw5wNUoCVwVe6N62GwYD4ZGqk_1HKz2JG2sRuvfns@z>

<status: not ready to merge until rocksdb 11.8.x available, see #576026>

As part of the `4.0.0` release, upstream has removed alternative on-disk storage engines such as rocksdb [1]. surrealdb 4 will automatically convert underlying data store. However, the better option is to allow nixpkgs users to update to latest 3.x version (and resolve identified security issues). Then users can upgrade to `4.x` on their own time schedule.

* diffs: https://github.com/surrealdb/surrealdb/compare/v3.0.0...v3.3.5 https://github.com/surrealdb/surrealdb/compare/v3.0.0...v4.0.0
* changelogs: https://surrealdb.com/releases/3.3 https://surrealdb.com/releases/4.0#release-4-0-0

[1] https://surrealdb.com/releases/4.0#4-0-0--one-storage-engine-from-server-to-browser

Supersedes: #492466

The following `security` issues will be resolved after backport is completed:

Resolves: NixOS/nixpkgs#543958
Resolves: NixOS/nixpkgs#544119
Resolves: NixOS/nixpkgs#544121
Resolves: NixOS/nixpkgs#544120
Resolves: NixOS/nixpkgs#573514
Resolves: NixOS/nixpkgs#583080

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/584181
base-commit: c6cc4e4900d483ce4d6ac2b0cfa51cc1ecf7c35f
