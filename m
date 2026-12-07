From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] treewide: migrate `fetchgit`-constructed FODs using `fetchTags` or `deepClone` from `postFetch` to `postCheckout` and don't leave `.git`
Date: Mon, 07 Dec 2026 02:00:03 +0000
Message-ID: <598551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598551
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207020003.wivbgvXizyqI854Vwv1NRMnNAKBnjUa-rArseDCE2NQ@z>

This PR transforms all `fetchgit`-constructed packages in Nixpkgs (package tests excluded) that set `fetchTags = true` or `deepClone = true` to achieve `leaveDitGit == false` and to run Git xommands inside `postCheckout`.

`fetchTags` and `deepClone` are chosen because they change the implicit default of `leaveDotGit` to `true`.

Such tree-wide transition helps enhance FOD stability and leaves room for `fetchgit` default behavoiur changes toward opting out `leaveDotGit`.

Maintainer pings and approval status:
- [x] openttd: @jcumming @fpletz @magicquark @iedame
- [x] trailbase: @lucasew @eljamm @ethancedwards8 @phanirithvij @Prince213
- [x] nvibrant: @mikaeladev
- [x] eduke32: @qubitnano
- [x] gn: @marcin-serwin @emilylange
- [ ] styluslabs-write: @lukts30 @Atemu
- [x] ultimate-doom-builder: @sophronesis
- [x] vdk3d-proton: (no maintainers) (vdk3d maintainer: @Borgvall)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/598551
base-commit: 5d110ab7ab576c273879ff25f7a6c0980cd1f504
