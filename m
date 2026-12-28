From: "Raina3266" <Raina3266@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wechat: fix stale Wayback snapshot for x86_64-linux
Date: Mon, 28 Dec 2026 12:40:38 +0000
Message-ID: <608456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608456
X-GitHub-Login: Raina3266
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228124038.ZMujYMevgrhCG9iYDaJ6wX_Pv1MJD3POd6IxWZzIND8@z>

Fixes https://github.com/NixOS/nixpkgs/issues/599986
Assisted-by: Delta (OpenAI GPT-6.3 Astra)

**Problem and cause**
- WeChat fails to build on `x86_64-linux` due to a hash mismatch.
- Requesting the November 20 snapshot from the Wayback Machine redirects to the November 11 snapshot.
- The older snapshot contains the `4.1.13.26` version instead of the expected `4.1.13.29` version.

**Solution**
- Replaced the incorrect snapshot URL with the December 26 snapshot in `sources.json`.
- Verified that the archived installer matches the current latest Wechat package.
- Successfully built the package locally using
`NIXPKGS_ALLOW_UNFREE=1 nix build --impure .#wechat --no-link -L`

**AI Usage**
- Investigated the root cause of the hash mismatch.
- Found and verified the correct snapshot which contains the `4.1.13.29` version.
- Made the one-line URL change pointing to the correct snapshot.
- Reviewed the PR wording.

I manually built and tested the package locally. I was able to log in and use the main features without noticing any obvious issues. I ran `nixpkgs-review` against my local base commit instead of the latest upstream master. No impacted package outputs were detected.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/608456
base-commit: 53bff2cd5a6e158ab667f57e3be62a7b56ff8ca0
