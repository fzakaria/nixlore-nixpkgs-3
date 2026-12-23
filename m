From: "kolloch" <kolloch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildRustCrate: include the source and patches in the metadata hash
Date: Wed, 23 Dec 2026 15:39:59 +0000
Message-ID: <606522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606522
X-GitHub-Login: kolloch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Code Assisted-by: Claude Code (Claude Opus 5.6)

Correctness fix that will be hit quite rarely in practice: Only if another crate depends on multiple crates with the same name/version but different sources by using the `src` attribute.

The metadata hash needs to disambiguate crates with the same name but which are different in some way. `buildRustCrate` allows overwriting the `src` but currently that does not change the metadata hash. That means that we can end up with multiple dependencies which are different but which clash.

Before this change, you could not have crates with the same name and version as dependencies if only the source was different. This c

This change calculates the metadata hash from data that includes the store path of the src. If it is not set, the hashes do not change. In that case, the crate source is fetched from the public registries. If the src is set, the hash is changed taking the src store path into account. That means rebuilds for crates with explicit srcs, e.g. from local paths, but then correctly disambiguates between crates with the same names but different sources.

## Things done

This is tested in a crate2nix `buildRustCrate` fork: https://github.com/nix-community/crate2nix/pull/613

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].
- Built on platform:
  - [X] x86_64-linux
  - [X] aarch64-linux
  - [X] aarch64-darwin
- Tested, as applicable:
  - [X] Test runs:
          `shell
          nix-build -A tests.buildRustCrate.test --argstr system x86_64-linux  --no-out-link -j auto
          nix-build -A tests.buildRustCrate.test --argstr system aarch64-linux --no-out-link -j auto
          nix-build -A tests.buildRustCrate.test --argstr system aarch64-darwin --no-out-link -j auto
          ```
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/606522
base-commit: eaa33ae88540b6a650d1092e5031c5b011af0222
