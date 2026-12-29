From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] [Backport release-26.11] surrealdb: 3.0.0 -> 3.3.5; surrealdb-surrealkv: 3.0.0 -> 4.0.2; surrealdb-rocksdb: init at 11.0.0-4-unstable-2026-04-27
Date: Tue, 29 Dec 2026 21:31:14 +0000
Message-ID: <609133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609133
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual backport of #584181. Needed to amend release notes for 26.11

---

As part of the `4.0.0` release, upstream has removed alternative on-disk
storage engines such as rocksdb [1]. surrealdb 4 will automatically
convert underlying data store. However, the better option is to allow
nixpkgs users to update to latest 3.x version (and resolve identified
security issues). Then users can upgrade to `4.x` on their own time
schedule.

* diffs:
    https://github.com/surrealdb/surrealdb/compare/v3.0.0...v3.3.5
    https://github.com/surrealdb/surrealdb/compare/v3.0.0...v4.0.2
* changelogs:
    https://surrealdb.com/releases/3.3
    https://surrealdb.com/changelog/surrealdb/4.0.2

* note: no easy way to add a simple warning at evaluation/build time, will
        just use release notes
  ```
    `lib.warnIf` will get blocked by nixpkgs CI
    meta.problems.deprecated also gets blocked by CI
    meta.problems.broken will remove it from evaluation entirely
    and does not accurately represent the problem
  ```
[1] https://surrealdb.com/releases/4.0#4-0-0--one-storage-engine-from-server-to-browser

Supersedes: https://github.com/NixOS/nixpkgs/pull/492466

The following `security` issues will be resolved after backport is
completed:

Resolves: https://github.com/NixOS/nixpkgs/issues/543958
Resolves: https://github.com/NixOS/nixpkgs/issues/544119
Resolves: https://github.com/NixOS/nixpkgs/issues/544121
Resolves: https://github.com/NixOS/nixpkgs/issues/544120
Resolves: https://github.com/NixOS/nixpkgs/issues/573514
Resolves: https://github.com/NixOS/nixpkgs/issues/583080
Resolves: https://github.com/NixOS/nixpkgs/issues/594104

---

surrealdb-rocksdb: init at 11.0.0-4-unstable-2026-04-27

`surrealdb` with the rocksdb backend no longer builds/compiles with the
official releases of `rocksdb` since `surrealdb@3.1.0` [1].

Discovered upstream added custom bindings to support "UDT-aware range delete
bindings" [2], which is only found in their fork of `rocksdb`. Specifically,
in the `cloud/11.0.0-4` branch [3,4].

Related to:
  [1] https://github.com/surrealdb/surrealdb/blob/v3.1.0/Cargo.lock#L7349
  [2] https://github.com/surrealdb/rust-rocksdb/pull/8
  [3] https://github.com/surrealdb/rocksdb/commit/c61f6b921d6f1db0bfa1d6f5490f942ebd8ee286
  [4] https://github.com/surrealdb/rocksdb/pull/1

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
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/609133
base-commit: 6b74742d2134d656cdaa6a875717b4055320c0df
