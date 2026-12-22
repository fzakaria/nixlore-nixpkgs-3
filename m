From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/71] ocamlPackages: enable strictDeps/structuredAttrs for mkDerivation
Date: Tue, 22 Dec 2026 14:04:07 +0000
Message-ID: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222140407.ayV694cCbFrzDgYgdbLCE7_mpnyv3bU9frZ_XWVbucU@z>

Preparation for https://github.com/NixOS/nixpkgs/pull/605566 / https://github.com/NixOS/nixpkgs/issues/205690

Since these packages use the generic `mkDerivation` they will not be automatically affected by enabling `__structuredAttrs` on the OCaml builders, so these needed to be done manually. Where applicable I have also enabled `strictDeps` and included slight modernisations.

I have verified that the commits up to `ocamlPackages.vg` do not (individually) change the CA hash(es) of the affected package.

The changes caused by the remaining commits seem innocent:

* Only changes in path ordering: uucp, uunf, topkg, b0, note, brr
* Only changes in store paths: camlp5
* Changes in store paths and some other bytes in the output: ocamlbuild, camlp4

Since the last two packages only have `__structuredAttrs` enabled, I don't see how these changes could be dangerous - in my preparation I have found that some ocaml packages are generally very sensitive to anything that goes into their derivation.

https://github.com/NixOS/nixpkgs/pull/605509 and https://github.com/NixOS/nixpkgs/pull/603257 could belong here as well, but they seemed different enough to warrant their own PRs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/605990
base-commit: ca436280865b58ce1240638ca1c4caf80550dab2
