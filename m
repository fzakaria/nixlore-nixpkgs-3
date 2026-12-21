From: "mfairley" <mfairley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] scie-pants: init at 0.13.4
Date: Mon, 21 Dec 2026 02:57:35 +0000
Message-ID: <605323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605323
X-GitHub-Login: mfairley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221025735.o13gIx4dgXTxnxhFLxnMsERRo-y9TPiPsJBKbiIfliA@z>

Pants is a build system. This packages the launcher (scie-pants).

https://www.pantsbuild.org/
https://github.com/pantsbuild/scie-pants/releases/tag/v0.13.4

Two notes:

1. Prebuilt `scie` binaries:
   - The `scie-pants` Rust crate cannot run standalone: `src/main.rs` requires `SCIE` set by `scie-jump` and delegates Python/Pants bootstrapping to the assembled `scie` lift manifest (`scie-jump`, `ptex`, `tools.pex`), which upstream builds with `a-scie/lift` (`science`) via network downloads.
   - Upstream publishes prebuilt static/signed binaries for `aarch64-darwin`, `aarch64-linux`, and `x86_64-linux` alongside `.sha256` checksum files, `sourceProvenance` is marked `[ binaryNativeCode ]`, and `installCheckPhase` verifies the executable and lift manifest offline via `SCIE=inspect` and `SCIE=list`.



2. Unwrapped instead of `buildFHSEnv`:
   - Follows the precedent of `bazelisk` for the bazel build system (we name this package `scie-pants`, it installs `pants`, and notes `programs.nix-ld.enable = true` for NixOS in `meta.longDescription`).
   - Wrapping the default package in `buildFHSEnv` (`bwrap` user/mount namespaces) breaks in restricted container/CI environments and can interfere with host sockets (such as `/var/run/docker.sock` for Pants's Docker backend) and `pantsd`, while adding overhead on non-NixOS Linux and macOS.

Related to #294330 (prior discussion on packaging Pants vs `scie-pants`).

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/605323
base-commit: 39d1f2a6f7dc1225b1b36238a997357b15e7dba5
