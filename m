From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linux_zen: fetch src tarball instead of git in update script
Date: Wed, 23 Dec 2026 20:43:42 +0000
Message-ID: <606630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606630
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223204342.YP-Lp7_IlewO-d_YZ1tP7-vcb84lUYBdBlKRdHozM68@z>

The update script uses `nix-prefetch-git`, which saves the source FOD under `/nix/store/<hash>-zen-kernel`, which is derived from the url [1^].

However, the derivation itself uses `fetchFromGitHub`, which expects the FOD name to be `/nix/store/<hash>-source` [2^]. This discrepancy causes the FOD to be needlessly re-fetched when building the package after an update, and in some cases may cause rate-limits by GitHub.

Instead, we can simply fetch the tarball using `nix-prefetch-url`, which keeps the FOD name consistent, and removes our dependancy on `nix-prefetch-git`.

[1^]: https://github.com/NixOS/nixpkgs/blob/8b51408ff6cd5d69a554b950f52aekj0b2408f2ce0/pkgs/build-support/fetchgit/nix-prefetch-git#L532-L536
[2^]: https://github.com/NixOS/nixpkgs/blob/5eef76b781f0da9efb2f04b2797c5a0f940a4316/pkgs/top-level/config.nix#L97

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/606630
base-commit: 2f22678d9c04fdc911efa9edae94a5d8c8262de8
