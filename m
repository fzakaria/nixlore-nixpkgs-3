From: "adi1ahmad" <adi1ahmad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] crorust: init at 0.0.3
Date: Tue, 22 Dec 2026 17:02:59 +0000
Message-ID: <606035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606035
X-GitHub-Login: adi1ahmad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Initial package for `crorust` (`0.0.3`), a cross-platform build, packaging, and signing CLI for Rust desktop and mobile apps (Android, iOS, macOS, Windows, Linux, and WebAssembly).

- Homepage: https://crorust.com
- Repository: https://github.com/adi1ahmad/crorust
- Release notes: https://github.com/adi1ahmad/crorust/releases/tag/v0.0.3

Also adds myself (`adi1ahmad`) to `maintainers/maintainer-list.nix`.

Notes on the derivation:
- Removes upstream `.cargo/config.toml` in `postPatch` because it hardcodes `target-dir = ".cache/target"` and `-fuse-ld=lld`.
- Includes `cacert` and sets `SSL_CERT_FILE` in `preCheck` so HTTP client unit tests can initialize TLS inside the sandbox.
- Sets `dontUseCargoParallelTests = true` to avoid a Linux `ETXTBSY` race in `crorust-runtime-stub` integration tests when fork-execing freshly written test binaries concurrently.
- *(Disclosure per the automation/AI policy: an AI assistant helped format and troubleshoot `package.nix`; I reviewed the changes and ran the build/tests locally.)*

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
GitHub: https://github.com/NixOS/nixpkgs/pull/606035
base-commit: cb31b1312fa843cd42fee36f71b9e00e0ef51eee
