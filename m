From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] fetchPnpmCache: init
Date: Sun, 14 Jun 2026 13:38:23 +0000
Message-ID: <531657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531657
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260614133823.cmJT6HhOenellegq_LSfpeuBEpOzRpJOVOQR6kF3GQk@z>

`fetchPnpmCache` is an alternative way to support pnpm builds within nixpkgs. The initial idea came from [importPnpmLock.nix][ipl] which generates a derivation for mitm-cache by parsing the pnpm-lock.yaml using IFD and fetching all declared dependencies. Once the derivation has been built its `iplConfigHook` takes over during `configurePhase` of the actual derivation and instructs `pnpm` to download its packages from the HTTP cache provided by `mitm-cache`'s config hook.

This implementation is very similar (in fact, the config hook is basically identical) to `importPnpmLock.nix`. The primary difference is that the cache is built in a fixed-output-derivation, exchanging the need for IFD for a fixed output hash.

The primary motivation for this implementation is that the existing fetcher `fetchPnpmDeps` is prone to breakage every time pnpm is updated. While future updates may break `fetchPnpmCache` as well (e.g. by requiring additional files from registries), we may be able to configure pnpm to skip these accordingly.

Implementation is at https://github.com/Scrumplex/pnpm-mirror

Might move it to nix-community, though technically the project is not Nix-specific.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[ipl]: https://tangled.org/scrumplex.net/importPnpmLock.nix

---
GitHub: https://github.com/NixOS/nixpkgs/pull/531657
base-commit: dbab80c21cf8ebb1d14ebb8db17374080540e192
