From: "Sander-Mirck" <Sander-Mirck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] apery: fix build by using material evaluator
Date: Wed, 16 Dec 2026 18:46:34 +0000
Message-ID: <603340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603340
X-GitHub-Login: Sander-Mirck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default `kppt` evaluator in apery requires the evaluation binaries (`KPP.bin`/`KKP.bin`) from the `eval/20190617` git submodule, which was hosted on Bitbucket at `hiraoka64/apery-evaluation-binaries-2019-06-17`. That repository no longer exists (HTTP 410), so `apery.src` fails to build with `fatal: could not read Username for 'https://bitbucket.org'`, and the engine cannot be built or run at all.

This changes the package to build with the upstream-supported `material` evaluator instead (`--no-default-features --features=material`, as documented in the upstream README: "If you do not use the evaluation file, build with material feature"). The material evaluator needs no external evaluation files (it is just `pos.material()`), so the Bitbucket submodule is no longer fetched (`fetchSubmodules` removed). The engine remains functional — it plays weaker than with kppt weights, but it builds and runs, whereas the current package does not build at all.

Verified locally:
- `nix build .#apery` succeeds, including the upstream test suite (78 passed) and the existing `installCheckPhase`
- `nix build .#apery.src` succeeds (this was failing before, see #603268)
- Manual USI smoke test: `isready` → `readyok`, then `go byoyomi 1000` → `bestmove ...`

Tagging maintainer @kachick. Alternative considered: drop the package entirely since upstream has been inactive since 2024-06-23 — but the fix above is minimal, keeps the package available, and can be reverted to kppt execution if the evaluation files reappear upstream.

Resolves #603268

## Things done

- [x] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md and other READMEs.
- [x] Follows the automation/AI policy.
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See nixpkgs-review usage.
  - [ ] Package tests at `passthru.tests`.
  - [ ] NixOS tests in `nixos/tests`.
  - [ ] Tests in `lib/tests` or `pkgs/test` for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/603340
base-commit: aea103d09123d6cf09d3d2ed012f8198e95a04ff
