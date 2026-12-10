From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/16] openssl: 3.5 -> 4.1
Date: Thu, 10 Dec 2026 21:05:56 +0000
Message-ID: <600497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600497
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210210556.Iz15n0M-YL7Z5AwxomUeiAfvRPkruC7ojsIG7nCzewg@z>

overview: https://github.com/openssl/openssl/blob/openssl-4.1/NEWS.md
changelog: https://github.com/openssl/openssl/blob/openssl-4.1/CHANGES.md

we aim to ship this upgrade from 3.5 lts to the non-lts 4.1 in the next couple months. at that point, we hope to be in a good position to upgrade to the 4.2 lts that will release in april in advance of the 27.05 release. this should allow us to frontload the majority of the migration work early in the release cycle and avoid scrambling at the last minute. see https://openssl-library.org/roadmap/index.html for further context on the openssl release schedule.

at time of opening, this is one big patch stack that we've used to test. combined with some of the prs listed below, we had the graphical iso building on a slightly older version of this stack, but we've since rebased onto a recent staging commit which may come with fresh new breakage. we have not built every change in this stack yet since rebasing.

we do not intend to ship this pr as-is. many of these changes should be split out into their own prs, especially the package updates which can and should be independently reviewed and tested. it's just way easier for us to test this as one big stack than it is for us to megamerge a dozen different prs at this point.

other prs that fix openssl 4 compatibility:
- https://github.com/NixOS/nixpkgs/pull/571737
- https://github.com/NixOS/nixpkgs/pull/586561
- https://github.com/NixOS/nixpkgs/pull/602068
- https://github.com/NixOS/nixpkgs/pull/602542
- https://github.com/NixOS/nixpkgs/pull/604302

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
  - [ ] Package update: when the change is major or breaking. (will add later on, since rebasing this to fix conflicts in relnotes constantly would be silly)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/600497
base-commit: 921dfaf6e42b641df0c46202eabe187006c74390
