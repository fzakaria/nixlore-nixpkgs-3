From: "M0streng0" <M0streng0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] jelu: init at 0.90.5
Date: Mon, 22 Dec 2025 12:55:08 +0000
Message-ID: <473285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473285
X-GitHub-Login: M0streng0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20251222125508.vF1EWIIjte2vmlpchZN83SfJHAGoXjO9X6TdiiLAzdA@z>

This PR introduces [Jelu](https://github.com/bayang/jelu), a self-hosted read and to-read list book tracker (a "personal Goodreads").

### Changes

- Package: `jelu` (v0.90.5), built entirely from upstream source.
- Module: `services.jelu`, providing declarative configuration, systemd hardening, database initialization and optional Calibre integration.
- Test: A container-based NixOS integration test verifying service startup, frontend availability, the PWA service worker and SQLite database creation.

### Packaging

- The Vue frontend is built separately using `buildNpmPackage` and embedded into the Spring Boot JAR.
- Gradle dependencies are pinned using `gradle.fetchDeps`.
- The upstream Gradle test suite is enabled.
- A minimal Java 17 runtime is used.
- Build timestamps are excluded for reproducibility.

### Validation

Successfully tested locally on `x86_64-linux`:

- `nix-build -A jelu --no-out-link`
- `nix-build -A nixosTests.jelu --no-out-link`
- `nix-build -A jelu --check --no-out-link`

The package closure is 524.6 MiB, approximately 40.7% smaller than the full JDK baseline.

The branch has been rebased against upstream master, and the NixOS 27.05 release notes have been updated.

**Note:** I've never contributed to a module addition before, so feel free to point out any flaws and advise me on how to make it better. Thanks for the understanding. :)

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/473285
base-commit: 4293ababd4033b12026af0846e9b4f9343ecbdba
