From: "irduke" <irduke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libpisp: fix path to default config
Date: Fri, 01 Jan 2027 21:48:42 +0000
Message-ID: <610314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610314
X-GitHub-Login: irduke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101214842.oBY71CPys8tkjdx1HQCI8znclIKdCGrJtKMDKbC7a4g@z>

## Description
Raspberry Pi 5 has an image processor chip and `libcamera` uses `libpisp` to set it up. Currently, it fails to find a default settings file when built with nix.
```
BE: Could not find config json file: /nix/store/0326qjiw1g9cyb1zdkp8yk0m2qzwyf42-libpisp-1.7.0/lib/libpisp/backend/backend_default_config.json
```
`libpisp` thinks it’s in a build folder because `RUNPATH` is not removed by nix.

https://github.com/raspberrypi/libpisp/blob/v1.7.0/src/libpisp/backend/backend_default_config.cpp#L36-L50

This patch makes `is_installed` return true even with a RUNPATH set. `libpisp` then correctly finds `backend_default_config.json`.

Related: #429288 -  it caused Boost to fail to load without a `RUNPATH`.

## Testing

Tested on a Raspberry Pi 5 with an IMX708 ribbon camera, running NixOS 26.11. The camera now successfully initializes.

Assisted-by: Claude Code (Claude Opus 5.6)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/610314
base-commit: 32ff6f4fcfe46b0c106e38681f18b147394f7376
