From: "fdnt7" <fdnt7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.mdformat-frontmatter: 2.0.10 -> 2.3.0
Date: Sat, 26 Dec 2026 23:59:39 +0000
Message-ID: <607819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607819
X-GitHub-Login: fdnt7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/butler54/mdformat-frontmatter/compare/v2.0.10...v2.3.0. A notable change is that 2.0.10 formats `title: "Test"` into `title: Test`, but 2.3.0 keeps the quotes in front matter.

Also fixes build failures for `python{`[`314`](https://hydra.nixos.org/build/358635643)`,`[`315`](https://hydra.nixos.org/build/358653839)`}Packages.mdformat-frontmatter`, due to 2.0.10 requiring `flit` <4 while `nixpkgs` has moved to 4.x ([downstreamed](https://github.com/NixOS/nixpkgs/pull/591501) then later [merged](https://github.com/NixOS/nixpkgs/pull/601400) in `master` recently).

Since [2.1.0](https://github.com/butler54/mdformat-frontmatter/releases/tag/v2.1.0), they [changed their build system](https://github.com/butler54/mdformat-frontmatter/pull/44) from `flit` to `hatchling`, so `pythonRelaxBuildSystem = [ "flit-core" ];` suggested by the tracking issue isn't needed for this release.

Tracking: https://github.com/NixOS/nixpkgs/issues/607761

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of ~~all binary files, usually in `./result/bin/`~~ **the plugin itself through `mdformat.withPlugins`**.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/607819
base-commit: 5a51a7ef614d9e09c3a6e176facdd7923162a836
