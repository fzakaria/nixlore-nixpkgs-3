From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/26] treewide: fix man pages and completions broken by cargo 1.100
Date: Wed, 30 Dec 2026 12:29:50 +0000
Message-ID: <609411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609411
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cargo 1.100 moved build script output from `build/<crate>-<hash>/out` to `build/<crate>/<hash>/out`; packages that install man pages or completions from there with a glob stopped finding them. All of these now install the same ones as before the update.

* `passless` also needed a patch so its tests can find the binary in the new layout (3c6ee141a73a2cf4cdb10d111418e386dcd4bbc3).
* `sequoia-sqv` and `sequoia-wot` have the same problem, but are fixed in #598119.

`installManPage` and `installShellCompletion` now fail when given no files, which would have caught most of these (ed38bc99ac398fdd198917f86ba001023e095df3). This also caught the same error in an existing test.

These were already broken before 1.100 for other reasons:
* `cargo`, `dmd`, and `pyradio` looked for their man pages in the wrong directory (9136f9b1b0bdc8051dee7fe7f233f3faa8bec293, b3cb113abaf2db7eac305291246c87ac934b35aa, f5c8fcfe617e0fd8c1195f9344b43e527a80f1ae)
* `dogedns` and `go-camo` didn't generate their man pages (8a6ad242adc47a0c422a260f7e61662324c910d5, c5c246f0035b345bf6b5f2299d64b4629ba53b4c)
* `infisical` and `nuttcp` never ran `postInstall` (8d205382d23970745971c35a30078e1dd5d828e0, 9384f08ac8c31f4d81c56f9194960ae0d3ded31a)
* `ndg` used the wrong filename for its zsh completion (e4262784ffd047956dd7112a4fc746ec5c919712)
* `libthai` doesn't have man pages, so I removed `installManPage` (49d31a1a0db1abd5c2489b66ed8130aca935271a)

I found these packages by checking every package that uses `installShellFiles` for man pages and completions that were in its cache.nixos.org build before cargo 1.100 but not after, and by grepping for `build/<crate>-*/out` paths.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/609411
base-commit: 65af2a4bf46ed21929d5011e757f0adfe22f4d67
