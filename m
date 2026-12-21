From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] perl: fix BSD cross-compilation, static builds and musl locales
Date: Mon, 21 Dec 2026 19:35:45 +0000
Message-ID: <605667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605667
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221193545.yZCM4frAo29Ww4ii4UzbIufwY9DdQA9yJWIGO4kHruc@z>

I ran into a few issues while trying to cross-compile Perl for OpenBSD and found similar problems on FreeBSD and NetBSD

This fixes cross-compilation to all three BSDs, static extensions and mixed locale handling on musl. Also drops an unnecessary glibc workaround

Cross-built and tested on FreeBSD, NetBSD, OpenBSD and AArch64 musl, including static builds

Regular OpenBSD builds still need #604946 for coreutils. Static FreeBSD and NetBSD were tested with local workarounds, with some UTF-8 locale limitations remaining on static NetBSD

Fixes #389201

Upstream PRs:
- https://github.com/arsv/perl-cross/pull/182
- https://github.com/arsv/perl-cross/pull/183
- https://github.com/arsv/perl-cross/pull/184
- https://github.com/Perl/perl5/pull/25328
- https://github.com/Perl-Toolchain-Gang/ExtUtils-MakeMaker/pull/496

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
GitHub: https://github.com/NixOS/nixpkgs/pull/605667
base-commit: e3525b35695bed1a44075bf32cb6a9cbfc4cdff9
