From: "rvveber" <rvveber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] _3code: init at 0.8.4
Date: Wed, 22 Jul 2026 20:45:11 +0000
Message-ID: <544676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544676
X-GitHub-Login: rvveber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260722204511.VrUjo0u_UeDMGWYQ9ALEbUf3jlBTo1HoEk6juzvrLx4@z>

Adds 3code 0.8.4, a terminal coding agent for multiple model providers.
- [Homepage](https://3code.capocasa.dev)
- [Upstream release](https://github.com/capocasa/3code/releases/tag/0.8.4)
- Builds from source with `buildNimPackage`; library revisions match upstream's `nimble.lock`.
- Preserves upstream's `3code` executable name and checks its version with `versionCheckHook`.
- Adds read/execute access to the Nix store inside the sandbox. Without this, the startup probe fails on NixOS and shell actions fall back to unconfined execution.
- Adds a NixOS VM regression test at `_3code.tests.sandbox`, covering command execution, allowed writes, and denied writes outside the allowed directory.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/544676
base-commit: 5a51a7ef614d9e09c3a6e176facdd7923162a836
