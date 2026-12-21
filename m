From: "thesn10" <thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gpac: add patches for 18 CVEs
Date: Mon, 21 Dec 2026 11:01:02 +0000
Message-ID: <605439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605439
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply the upstream fixes for 18 CVEs to the stable `gpac` 26.07.0. `gpac-unstable` already contains them since #595530.

CVE-2026-152918 needs two upstream commits, so there are 19 patches for 18 CVEs.

Notes on the patches:
- CVE-2026-145487: the upstream commit does not apply to 26.07.0, so `CVE-2026-145487.patch` is a manually rebased version that adds the same `gf_list_del_item` call at the four corresponding places.
- CVE-2026-136193, CVE-2026-136194 and CVE-2026-140037: the upstream unit test changes are excluded.

Closes #594159
Closes #594176
Closes #594184
Closes #594187
Closes #596261
Closes #596263
Closes #596271
Closes #599332
Closes #599349
Closes #599369
Closes #599403
Closes #599416
Closes #599417
Closes #599424
Closes #603687
Closes #603694
Closes #603725
Closes #603729

AI disclosure: the patches were collected, rebased and built with Claude Code (claude-sonnet-5-5). This description was drafted by it as well.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/605439
base-commit: 2911d17882719f92fe629d6724eb5517b77c16cc
