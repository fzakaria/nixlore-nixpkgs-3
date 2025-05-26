From: "archer-65" <archer-65@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mongoc_2: init at 2.6.0
Date: Mon, 26 May 2025 19:46:12 +0000
Message-ID: <411219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411219
X-GitHub-Login: archer-65
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250526194612.I7k9sw4gY7YljykYCrBjKISp5nlYsoM13pRpunjwY-Q@z>

From https://github.com/NixOS/nixpkgs/pull/405002

The [update from mongoc 1.30.2 to 2.0.0](https://github.com/NixOS/nixpkgs/pull/395262) previously broke (my fault) nixpkgs. To avoid similar issues again, I thought about simply supporting the package for both version 1 and version 2. This is only a proposal, but maybe better than just [commenting recent PR to update from 1.30.3 to 2.1.0](https://github.com/NixOS/nixpkgs/pull/405002#issuecomment-2869663611)

Note that:
- It's my first time adding a new package while keeping a previous major version. If the commit message or package structure is wrong/could be improved, let me know.
- I used the same approach of other packages under `pkgs/by-name`.
- I set the default version to 1.30.8 to not break any of `mongocxx`, `libmongocrypt`, `n8n`, `open5gs`, `rsyslog`
- We could use `mongoc_2` with `collectd` and `syslogng`, as they seem to work fine with it.
- We could set `mongoc_2` as the default version and set `mongoc_1` where needed.
- The latest version of `mongoc_1` should be updated to `1.30.8` after merging this commit.

## Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [NixOS 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) NixOS Release notes)
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/411219
base-commit: e9d5d76518ddbbd519d420c78f3ca473b394900c
