From: "Sha1rholder" <Sha1rholder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] [Backport release-26.11] codex: 0.171.0 -> 0.180.0
Date: Thu, 31 Dec 2026 21:20:33 +0000
Message-ID: <609962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609962
X-GitHub-Login: Sha1rholder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231212033.kYzXEa8IJ0c7CYjda6v_iY8hhid2TiIuKoFZtJjX1Iw@z>

Backport 0.180.0 in master to 26.11

- #592686 codex: 0.171.0 -> 0.172.0
- #596452 codex: 0.172.0 -> 0.173.0
- #597367 codex: 0.173.0 -> 0.174.0
- #599764 codex: remove delafthi from maintainers
- #599924 codex: 0.174.0 -> 0.175.0
- #600896 codex: 0.175.0 -> 0.177.4
- #602849 codex: consolidate the release updater
- #603296 codex: 0.177.4 -> 0.179.0
- #606248 codex: 0.179.0 -> 0.180.0

https://github.com/openai/codex/blob/rust-v0.180.0/CHANGELOG.md

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- [x] `git diff --check`, `nixfmt --check`, `bash -n`, `patch --dry-run`
- [x] `nix-instantiate --eval --strict -A codex.drvPath` (x86_64-linux, aarch64-linux, aarch64-darwin)
- [x] `nix-build --dry-run -A codex -A codex.tests.voice-runtime -A codex.tests.app-server-daemon` (x86_64-linux)
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/609962
base-commit: 80d7f64a9e6de882975db7c0d7288da55e3493c1
