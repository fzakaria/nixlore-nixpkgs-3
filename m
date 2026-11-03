From: "kaayzouee" <kaayzouee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] antlr3_5: make code generation reproducible
Date: Tue, 03 Nov 2026 16:21:58 +0000
Message-ID: <582738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582738
X-GitHub-Login: kaayzouee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261103162158.T8bb-xjh2F99nxUJsMXMCq68-_Cryn2nU-NpCNlLxhw@z>

Fix reproducibility issues in `antlr3_5` by normalizing generated timestamps and preserving deterministic iteration order during Java code generation.
Supersedes the ANTLR specific part of PR #580430 by applying the fixes to the shared Nixpkgs package instead.

## CHANGES
  - Replace timestamps embedded in generated Java sources with a fixed value.
  - Replace unordered `HashSet` allocations with `LinkedHashSet` for imported rules, AST rewrites and exception declarations.
  - Recompile the affected Java classes from the ANTLR 3.5.2 sources and update the upstream complete JAR with deterministic class ordering and timestamps.
  - Add `passthru.tests.reproducibility` covering grammar imports, nested AST rewrites, exception ordering, timestamp normalization and generated-output consistency.
## X86_64
  - All checks passed:
```bash
nix-instantiate -A antlr3_5
nix-build -A antlr3_5
nix-build -A antlr3_5 --check
nix-build -A antlr3_5.passthru.tests.reproducibility
nix-build -A antlr3_5.passthru.tests.reproducibility --check
```
## Darwin (OUTDATED)
Tested successfully on aarch64-darwin (Apple Silicon, macOS 27.2, Nix 2.35.4).

* antlr3_5 builds successfully.
* passthru.tests.reproducibility passes.
* Both derivations pass nix build --rebuild.
* ANTLR CLI smoke test passes (ANTLR Parser Generator Version 3.5.2).

All checks passed.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/582738
base-commit: 1df80b4e835157f8a68163d87a25da9362067295
