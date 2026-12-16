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
Message-ID: <20261216184634.DaQaRJa56rI2ZqTYhAVOgSbQE1PR7oZ2Sgx2t6AmmbQ@z>

## Summary

`apery` does not build at all right now: `nix build .#apery.src` fails while fetching the `eval/20190617` submodule from Bitbucket (`fatal: could not read Username for 'https://bitbucket.org'`). That repository returns HTTP 410 — it is gone, and I could not find a mirror of it.

The default `kppt` evaluator in apery loads `KPP.bin`/`KKP.bin` from that submodule. Upstream also ships a `material` evaluator that needs no external files, and its README documents building with it when you do not have the evaluation file. This PR switches the package to that configuration (`--no-default-features --features=material`) and drops `fetchSubmodules`.

Trade-off, stated plainly: the engine plays weaker with `material` than with the `kppt` weights. But weaker-and-building beats not-building. A release-note entry under *Backward Incompatibilities* in `rl-2705.section.md` flags the change. If the evaluation binaries ever reappear upstream, `kppt` can be restored easily; if you'd rather drop the package than ship a weaker engine, that's fine with me too — it's your call as maintainer, [@kachick](https://github.com/kachick).

How I verified (x86_64-linux, sandbox on):

- `nix build .#apery` — passes, including the 78 upstream tests and the existing `installCheckPhase`
- `nix build .#apery.src` — passes (this is what was broken)
- `./result/bin/apery` with `isready` / `go byoyomi 1000` — replies `readyok` and a `bestmove`

Applies cleanly on top of current `master`.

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
  - [x] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

## Disclosure (automation/AI policy)

This PR was prepared with LLM assistance: OpenCode (Muse Ember 1.1). I reviewed the diff, ran the builds and tests cited above myself, and I'm responsible for answering review questions about it. The commit carries the corresponding `Assisted-by:` trailer; this note is the separate disclosure for the PR description (§Transparency).

Resolves #603268

---
GitHub: https://github.com/NixOS/nixpkgs/pull/603340
base-commit: aea103d09123d6cf09d3d2ed012f8198e95a04ff
