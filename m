From: "kolloch" <kolloch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildRustCrate: deduplicate completeDeps without lib.unique
Date: Mon, 14 Dec 2026 22:38:10 +0000
Message-ID: <602526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602526
X-GitHub-Login: kolloch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Claude-Session: https://claude.ai/code/session_0133xrijxybQVKVW7SbhodWu

This is an internal only change to buildRustCrate. It used lib.unique to ensure the deps are unique which has quadratic complexity. Using the derivation name string instead, we could create a small special-cased implementation pretty much performing linearly (or close to).

I exercised this code quite heavily with my own buildRustCrate version bundled in crate2nix -- and it improved evaluation performance a lot.

## Things done

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].
- Built (well evaluated and build things with crate2nix) on platform:
  - [X] x86_64-linux
  - [X] aarch64-linux
  - [X] aarch64-darwin
- Tested, as applicable:
  - N/A [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/602526
base-commit: a624ee992962536233e47d0830723e838e7f5232
