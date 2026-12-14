From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] perlPackages.NetSSLeay: 1.92 -> 1.97_01
Date: Mon, 14 Dec 2026 04:31:30 +0000
Message-ID: <602181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602181
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/radiator-software/p5-net-ssleay/blob/1.97_01/Changes
diff: https://github.com/radiator-software/p5-net-ssleay/compare/1.92...1.97_01

the principal motivation is to get support for openssl 4, as part of our ongoing migration to openssl 4 by default (#600497). here, we're attempting to upgrade to the 1.97_01 prerelease to do so, as there's no apparent timeline for a stable 1.98 release.

there is arguably some risk to doing so, given it's, yknow, not officially released. however, looking at [the commits between 1.96 and 1.97_01](https://github.com/radiator-software/p5-net-ssleay/compare/1.96...1.97_01), there are fairly few and all relatively small and well-scoped. most of it is introducing changes to functions that are conditional on #define, which doesn't seem too bad.

additionally, this release has been tested in the wild. fedora 45+, which is on openssl 4, current applies upstream pr 553 as a patch: https://src.fedoraproject.org/rpms/perl-Net-SSLeay/blob/0b682b92e316198786e1eb2f6523e6d3ee55f99e/f/553.patch. this is the large majority of changes in 1.96...1.97_01. personally, we'd rather take the additional test fixes that are part of 1.97_01 rather than just apply that patch, but we could upgrade to 1.96 and apply a similar patch instead.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/602181
base-commit: 33467048b17b7df590f79299b9d4cf04772cafea
