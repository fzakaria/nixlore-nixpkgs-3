From: "glop102" <glop102@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rust platform: cross-compilation correct libs for build platform linking
Date: Mon, 23 Nov 2026 22:21:24 +0000
Message-ID: <592304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592304
X-GitHub-Login: glop102
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261123222124.bq3phcv7flWuh_iLOczPCxfNg4gFmIsRQgsWvXOonM4@z>

Cargo builds from cross compiling was breaking. I have a downstream repo that had a few packages that were hitting this problem but i found a reproduction of the same issue in nixpkgs. (extra eval to remove the aws-lc which is a different problem to fix)
```
nix build --impure --no-link -L --expr '
  let
    pkgs = import ./. { localSystem = "x86_64-linux"; };
    cross = pkgs.pkgsCross.aarch64-multiplatform;
  in
  (cross.rustical.override { aws-lc = null; }).overrideAttrs (old: {
    nativeBuildInputs = old.nativeBuildInputs ++ [ pkgs.sqlite ];
    dontCargoUseSystemLibs = true;
    env = old.env // { AWS_LC_SYS_USE_SYSTEM = false; };
  })
'
```
This looks like it is grabbing the aarch64 lib while trying to get a build step finished for the sqlx-macros to build so it can run something. The build platform needs to be what it actually links against since it is running a binary on the build platform to perform the macro work before generating the actual target binary.

I had my agent search for similar things and ran across https://github.com/NixOS/nixpkgs/pull/196333 which seems to have stalled?

In short, if the package is not defining in its ENV its own `HOST_PKG_CONFIG` then we can set it to the provided value from `PKG_CONFIG_FOR_BUILD` which come from pkg-config. This just transfers the env variable name to have pkg-config-rs pick it up.

(code changes made by GPT 6.2 Sol)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
    - rustPlatform.cargoSetupHook.tests.pkgConfig
    - rustPlatform.cargoSetupHook.tests.pkgConfigCross
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

(still waiting on nixpkgs-review - have to compile a lot to do it on the staging branch)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/592304
base-commit: fa5cd055a6edd81835467900c009fa72bc86ddee
