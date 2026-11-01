From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] unpackerr: 0.16.1 -> 1.1.1, nixos/unpackerr: configure via environment variables
Date: Sun, 01 Nov 2026 09:01:20 +0000
Message-ID: <581672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581672
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261101090120.r-LjKiBV9PpHkYk1lAtXbuQhHw0CkOf2Iz9xZZJXVGs@z>

[changelog](https://github.com/Unpackerr/unpackerr/compare/v0.16.1...v1.1.1), [upgrade guide](https://unpackerr.zip/docs/install/upgrading)

- drops the immutable config
  - unpackerr 1.0 adds a web ui that treats the config file as mutable
- passes `settings` as `UN_*` environment variables, which take precedence over the config file
  - the web ui gracefully shows entries as non-configurable when the corresponding env var is present
  - attribute names follow the env var names
    - `passwords`, `exclude_paths`, and `wait_extensions` become `password`, `exclude_path`, and `wait_extension`, respectively
    - everything else works without translation
- builds the frontend as `passthru.frontend` with `nodejs_26` and runs its tests
- skips four RAR set tests that read xtractr's fixtures through `go list -m`, which reports no module directory in vendor mode
- adds `dataDir` and `logDir`, bind-mounted like prowlarr's `dataDir`
- expands the tests to cover the new module functionality
- cleans up the module and test code
- adds myself as maintainer
- adds an `rl-2705` release note

Assisted-by: OpenCode (Claude Opus 5.5)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/581672
base-commit: f0695c689d1f111c086717786e4a2682e17ec6c8
