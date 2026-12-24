From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] [Backport staging-26.11] selinuxPackages: 3.11 -> 3.12.1
Date: Thu, 24 Dec 2026 03:41:33 +0000
Message-ID: <606769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606769
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224034133.0Zm0AzY2g90BXK0hwED7t6VOpTrRtQlzqQtiDu7whTM@z>

See #606748. Had to also backport 808be94bc2fff25fcbd04644656e888de7c2fd8d which is when secilc got added.

Backporting because of a lot of hardening: https://github.com/SELinuxProject/selinux/releases/tag/v3.12

Testing (on release-26.11):
```
git cherry-pick --no-gpg-sign a67c502c37662b5fa7b6d523bf448ec56e786140 f273bfe94b9a0e9073bebbc58c494d9d83dbd071 1337637a92a6e4b36b6458b930606891b31229f3 f562ea576f770731d46c19d40fed327d7f3c74e6 2088b8fb195e3196b8deb14ff8cb3ebc9aa2a624  bd237ecca2a1f52bde180e276c19df4c8227cfdc 061ee3730c20d4ca44408b7e36c6a0e004c32e7e 4342e9249b00b2dbdc7435cf96b8d4146e531864 a7cb6d65639c8df0be3ff2ef68739293c5b448cb f22fed780b52cd5aa11e992b261af7e4e608df6a  6d1692dc9a7c17c966d8d4f076bebe29e9819526 a4eab49fc37f3002c982dca6bf8af7e7280fdc56 4dca3f8144d4005f063542c379d39989d57c1cfb 09723b0c9766b3819344fd34236cf5f4ca786bd0`

nix-build -A selinuxPackages pkgsCross.aarch64-multiplatform.selinuxPackages
```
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
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/606769
base-commit: 5c3b513e0107899998264745ac2b5ad4ee43c1d2
