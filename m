From: "sini" <sini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos/autorandr: build matrixOf's functor from exported bindings
Date: Wed, 18 Nov 2026 01:40:37 +0000
Message-ID: <589721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589721
X-GitHub-Login: sini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261118014037.Dio0TXd5vYcTXNJ4LjS3YEagyNHCpFuv-gdUcYmn2lY@z>

On stock nixpkgs, declaring autorandr's `transform` option twice makes `lib.evalModules` fail:
```
error: attribute 'elemTypeFunctor' missing
```
The module-local `matrixOf` type (used by `services.autorandr.profiles.<name>.config.<output>.transform`, since 0cb9aa055ccb) builds its functor with `lib.types.elemTypeFunctor`, which `lib/types.nix` doesn't export. Anything that forces the functor fails: a second declaration, where `typeMerge` runs, or a tool that inspects option types. A normal autorandr config doesn't hit it.

This patch builds the functor locally from `lib.types.defaultFunctor`, with the same element-merging `binOp`, so the matrix type is preserved when declarations merge. It doesn't export a helper.

Repro, from the repo root:
```nix
let
  lib = import ./lib;
  m = import ./nixos/modules/services/misc/autorandr.nix {
    inherit lib; config.services.autorandr = { }; pkgs = { };
  };
  profile = m.options.services.autorandr.profiles.type.nestedTypes.elemType;
  output = ((profile.getSubOptions [ ]).config).type.nestedTypes.elemType;
  transform = (output.getSubOptions [ ]).transform.type;
in
(lib.evalModules {
  modules = [
    { options.y = lib.mkOption { type = transform; }; }
    { options.y = lib.mkOption { type = transform; }; }
    { config.y = [ [ 1.0 0.0 0.0 ] [ 0.0 1.0 0.0 ] [ 0.0 0.0 1.0 ] ]; }
  ];
}).config.y
```
Exporting `elemTypeFunctor` wouldn't be enough on its own -- it's called with `"attrsWith"`, so the merged type would come back as `attrsOf float` and reject the matrix.

Checked by evaluation only: the repro fails before and returns the matrix after; a NixOS config with and without `transform` set evaluates the same; the `services.autorandr` option docs are unchanged. There's no autorandr NixOS test.

I used an AI assistant (Claude Code) to track this down, write the fix and draft this description; I've reviewed both.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux (evaluation only; no builds run)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/589721
base-commit: d02fad7fb84188a42ec5f647ee494c0edbc302a9
