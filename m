From: "faretek1" <faretek1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kde-thumbnailer-apk: init at 2.0
Date: Wed, 16 Dec 2026 21:24:21 +0000
Message-ID: <603413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603413
X-GitHub-Login: faretek1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216212421.lSv8JvxgNGasEOUIVVVi-k-V-JTJjwPvE-2D3ZXuzuA@z>

> Continuation of #597654

I have created a derivation for the `kde-thumbnailer-apk` package which currently exists in the archlinux AUR but not yet in nixpkgs. I have never contributed to nixpkgs before, <s>and I am not sure if this package actually works yet (all I know is that it compiles) - i will verify this _later_</s>. The package works as far as I can tell with my dolphin installation (can render `.apk` thumbnails by adding to `environment.systemPackages`, similar to other thumbnailing tools. So sorry if this is low-quality, but at least it was written "by hand".

It is based on [this AUR pkgbuild](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=kde-thumbnailer-apk)

Some things I am not sure about:

- [x] `meta.license`: In the AUR, it is licensed as gpl2-only, gpl3-only, or LicenseRef-KDE-Accepted-GPL. I am not 100% sure about how this is meant to be translated to nix
- [ ] I have put `shared-mime-info` into `nativeBuildInputs` now, since that 's what i see other packages seem to do.
 - [there is a license comment here so maybe I can just refer to that instead. is that valid? gpl2+?](https://github.com/z3ntu/kde-thumbnailer-apk/blob/main/apkcreator.cpp)

TODO:

- [x] Ensure the cmake flags are actually correct and reflect what the PKGBUILD does
- [x] actually use the `.so` file in dolphin to check if it works

## Things done

It appears that I will need to come back and complete some of these still:

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
     - The program itself is a `.so` file. I have preliminarily confirmed that it results in correct apk previews in dolphin. As for some of the outputs, I am not sure what they actually do, but the code works.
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

## it works:

https://github.com/user-attachments/assets/0c76d235-e788-4789-81e5-14378570f475

---
GitHub: https://github.com/NixOS/nixpkgs/pull/603413
base-commit: 890ecb19c0d7f30b0729f78242b60a54f2f6d730
