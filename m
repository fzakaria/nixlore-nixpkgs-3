From: "TheLimifiedLime" <TheLimifiedLime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] betaflight-configurator: rename to betaflight-app, 2026.6.2 -> 2026.12.1, include udev rules
Date: Wed, 09 Dec 2026 04:55:59 +0000
Message-ID: <599691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599691
X-GitHub-Login: TheLimifiedLime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209045559.xRR3RVGqznTgtXjFwO2uPFNaV8e1IZ56mMF4yOkW2Qk@z>

Renamed from `betaflight-configurator` to `betaflight-app` to match upstream.

Bumped version from `2026.6.2` -> `2026.12.1`. The app uses the commit hash from git to for displaying in the UI, and in a test, so I patched both to use the version so a specific commit's hash doesn't have to be set. Changelog: https://github.com/betaflight/betaflight-app/releases/tag/2026.12.1

Also included the udev rules from [upstream](https://betaflight.com/docs/wiki/guides/current/USB-Flashing#fedora) so they can be used in `services.udev.packages = [ pkgs.betaflight-app ];`. These are used to flash flight controllers in DFU mode. Closes #303151

I decided to bundle these all together but I can also split up into separate PRs if needed.

## Things done

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].
- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [X] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [X] Package update: when the change is major or breaking.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/599691
base-commit: 693572722c1ac262235e44b5bc8dc4104fdcc3c1
