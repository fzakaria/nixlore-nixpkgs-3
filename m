From: "DaVinci42" <DaVinci42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] various: unbreak packages on darwin (7/8)
Date: Wed, 02 Dec 2026 06:49:12 +0000
Message-ID: <596451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596451
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202064912.skb9YnYzs118dE7meSFtxReeJkjhMISZeEFGrbnZdkY@z>

Tracking #580596

Unbreak on `aarch64-darwin`:
- `signal-backup-deduplicator`
- `swego`
- `tartan`
- `tipidee`
- `vors`
- `vsmartcard-pcsc-relay`
- `wahay` (enable `__darwinAllowLocalNetworking` and rewrite hardcoded `/tmp/wahay` in `preCheck`)
- `zmap`
- `mruby` (enable `__darwinAllowLocalNetworking` for `mruby-socket` tests)
- `ragelDev`

Local verification (`aarch64-darwin`):
- Built all 10 packages (and `mruby.tests.version`) with `--option sandbox relaxed` and passed `nixpkgs-review --option sandbox relaxed` (10/10)
- Smoke-tested all built binaries (`signal_backup_deduplicate`, `swego --help`, `tartan` + `20.1/libtartan.so`, `tipideed -h`, `vors-keygen -h` / `vors-server -h`, `pcsc-relay --help`, `wahay --version`, `zmap --version`, `mruby -e 'puts 1 + 2'`, `ragel --version`) and verified `otool -L`

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/596451
base-commit: fae8f0464fcf97c793e7103e55058d0b17ec0113
