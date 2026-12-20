From: "tkyanko" <tkyanko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] jolt-physics: Use `apple-sdk_15` as build input
Date: Sun, 20 Dec 2026 04:27:20 +0000
Message-ID: <604936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604936
X-GitHub-Login: tkyanko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220042720.uHCL3F3rpqU81VMqYEJ0nc-5nFI3PQGikvVfDiu3smM@z>

This PR adds `apple-sdk_15` as a build input for `jolt-physics`, as it now uses features not available in SDK 14 (e.g. `MTLPipelineOptionBindingInfo`). This is intended to fix the build failure reported in #602478. Some build targets that are not installed are also removed, as they rely on the Metal compiler that is included in Xcode, and not available via `nixpkgs`.

## Things done

- Add `apple-sdk_15` as a build input to `jolt-physics`. This is only included for `Darwin` builds.
- Disable the "samples" and "viewer" CMake targets when built for Darwin, as they require the Metal compiler that is only available from Xcode. As these are not installed by the derivation, this change should have no impact on users. To be safe, however, they are only disabled on Darwin, so Linux builds are not impacted.

NOTE: This PR contains work that was developed using an AI tool for debugging and some initial code generation, but the final code, comments, and documentation have been significantly edited or written by hand.

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/604936
base-commit: 3b8b435ea19a7815ead26d9403e21d862b9546b2
