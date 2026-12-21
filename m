From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zig.fetchDeps: implement with lib.extendMkDerivation
Date: Mon, 21 Dec 2026 19:16:38 +0000
Message-ID: <605659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605659
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221191638.EODBLmVwknmr1NDeUvn4vtz2CriJPTmaXNy8dCFszDA@z>

it currently requires some ad-hoc overriding to make `fetchDeps` work properly with e.g. a `patches` field, where someone might reasonably want to `fetchDeps { inherit (finalAttrs) pname version src patches postPatch; hash = ""; }` where `patches` and `postPatch` affect the `build.zig.zon` and thus the output hash. it's *possible*-ish right now, but not pretty to do so. we could add an ad-hoc `patches` and `postPatch` and whatever-else-one-might-want to override and then run `patchPhase` inside the current `runCommand`, but that's a bit hacky; we don't want to reinvent stdenv machinery.

instead, we can just use the tools we already have, i.e. `lib.extendMkDerivation`, to do this work for us. that means we automatically get all of the nice phase and overriding machinery of `stdenv.mkDerivation` and maintain the same nice fetcher interface. for another fetcher which uses the same pattern, see `fetchGoModules`.

original motivation: https://github.com/NixOS/nixpkgs/pull/604323

we've tested this with a number of derivations which are producing the same FOD hashes as before.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/605659
base-commit: 4f76ac5a63df4c7a288799f9684eb77b3d1204c6
