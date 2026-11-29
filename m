From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] systemd: sort the meson options, enable strictDeps
Date: Sun, 29 Nov 2026 02:17:05 +0000
Message-ID: <594846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594846
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261129021705._Fu9bN0UnrFu0OKhkpzm4uT1uVV9VCGgq7XJVrMoTTo@z>

The meson option are now categorized and sorted to match systemd 263's [meson_options.txt](https://github.com/systemd/systemd/blob/v263-rc1/meson_options.txt).
This also shifts the conditionals to live inside the options; some settings like vmlinux-h are therefore set even when unused by the build, and settings like bashcompletiondir are set to the empty string when not disabled instead of being omitted entirely.

While this introduces churn, I think its good to rip that band-aid off sooner rather than later as the list of meson options in the nixpkgs derivation was almost entirely unsorted. Upstream systemd sorted everything in [this commit](https://github.com/systemd/systemd/commit/f7e15328b0a7ddc0f47c9d1aa1350ba111f926ba), so we don't have to do any of the categorization ourselves: we can just match what upstream is doing.

This also properly asserts that systemd-sysupdate depends on systemd-importd.

AI was used while developing this PR, but none of the output that was written made it into the commit.

I also enabled `strictDeps`, which didn't affect the build. As suggested [here](https://github.com/NixOS/nixpkgs/pull/594575#issuecomment-7260647161).

## Things done

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].
- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [X] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/594846
base-commit: 854cc720b4a7046f85db4fa8d96a5477b86e9c83
