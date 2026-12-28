From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mame: backport upstream fixes for Clang 23 errors
Date: Mon, 28 Dec 2026 07:16:45 +0000
Message-ID: <608371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608371
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- apollo/apollo.cpp: worked around error with Clang 23.1.3 https://github.com/mamedev/mame/commit/9079d4b05cbdc7bff196bcec0ae8a78cc59f82c5
- devices/sound/okim6258.cpp: fixed compile on Clang 23.1.3 https://github.com/mamedev/mame/commit/88b514cee30d5b463d5dc0bc8e65133d444701bb
- ymfm: fix -Warray-bounds error on Clang 23 for the OPN engine https://github.com/mamedev/mame/commit/5f595975d6d1d172e225e2fea9a3cdffc7d450e9

Fixes `mame` build on aarch64-darwin. (Hydra failure: https://hydra.nixos.org/build/358260989)

(There are [several other upstream commits](https://github.com/search?q=repo%3Amamedev%2Fmame+%22clang+23%22&type=commits) that mention Clang 23, but they seem to specifically be fixing Windows builds, which this derivation doesn't target.)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
	  - Don't have access to an Apple Silicon-based Mac to run it on. Ran the build on GitHub Actions.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/608371
base-commit: 53b2ac5d564ce2195d3db12e8a771f0e65a00fae
