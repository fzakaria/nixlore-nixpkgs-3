From: "swsammy" <swsammy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] audacity: 4.0.0 -> 4.0.2
Date: Sun, 20 Dec 2026 07:34:39 +0000
Message-ID: <604966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604966
X-GitHub-Login: swsammy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

The automatic update to Audacity 4.0.2 fails because the macOS
deployment-target patch still expects 10.15, while 4.0.2 sets 13.0.
The new release also needs additional libraries to configure
successfully. In the desktop build, newer Qt cuts off button labels.

## Change

Update to [Audacity 4.0.2](https://github.com/audacity/audacity/releases/tag/Audacity-4.0.2),
refresh the deployment-target patch, and add the required system
libraries. Use the bundled VST3 SDK and backport the
[Muse Framework button fix](https://github.com/musescore/muse_framework/pull/389)
so button labels display in full.

## Scope

The LV2 dependencies are Linux-only. The updater and usage-info
changes are tracked separately in #604947.

## Verification

Built `6b2606167` on `x86_64-linux`. The version check, plugin
registration self-test, and offscreen launch passed. I also opened
the desktop build and confirmed the button labels looked right.

Evaluation passed on `aarch64-linux` and `aarch64-darwin`.
Build and runtime verification covered `x86_64-linux` only.
Would appreciate an `aarch64-darwin` build test since the deployment-target patch changed.

I used AI tools to write and review this patch.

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
[nixos/tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/604966
base-commit: 00e2add43aaa5034640825c4779ab8d32b4f5819
