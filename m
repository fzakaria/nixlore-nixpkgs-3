From: "MrTipson" <MrTipson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildRustPackage: use finalAttrs when propagating cargoPatches
Date: Tue, 29 Dec 2026 22:27:10 +0000
Message-ID: <609174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609174
X-GitHub-Login: MrTipson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229222710.1eUZzu8J-27RZRLOS91sNhDUzbRFjBjLbKwzJz-dLMU@z>

Made it so cargoPatches is taken from finalAttrs, to ensure buildRustPackage behaviour is more consistent between normal usage and when overriding.

Right now, this doesn't work as you would expect, since cargoPatches from destructured args will always show up as empty:
```nix
{ fetchFromGitHub, niri }:
niri.overrideAttrs (old: {
  cargoPatches = (old.cargoPatches or []) ++ [ ./cargo.patch ];
  cargoHash = "sha256-somehash...";
  patches = (old.patches or []) ++ [ ./feature.patch ]; 
})
```
One thing that still doesn't work, although I'm not sure why is this:
```nix
{ fetchFromGitHub, niri }:
niri.overrideAttrs (old: {
  cargoPatches = [ ./cargo.patch ];
  cargoHash = "sha256-somehash...";
  patches = [ ./feature.patch ]; 
})
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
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

**CC**: @ShamrockLee I saw you did a bunch of things regarding both buildRustPackage and other attribute overriding behaviour/fetchers. Is this something you've looked at already?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/609174
base-commit: 59f35bde2e43850aadfa57c30422a489b34a4428
