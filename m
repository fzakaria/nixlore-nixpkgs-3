From: "pcressant" <pcressant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qemu: disable brltty support for the NixOS test runner
Date: Mon, 14 Dec 2026 20:59:34 +0000
Message-ID: <602486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602486
X-GitHub-Login: pcressant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since I enabled brltty (BrlAPI) support in qemu in July, the brltty maintainer's work has slowed down considerably: their latest PR has been waiting for 5 months. They explained to me that reviews were much faster before this change.

By disabling brltty in the `qemu_test` variant, brltty changes should no longer have to go through `staging-nixos` and can go straight to `master`.

Before/after for a brltty version bump (`ci/eval`, x86_64-linux):

| | rebuilds | `10.rebuild-nixos-tests` |
|---|---|---|
| current master | 49 | yes |
| with this change | 34 | no |

`qemu`, `qemu_kvm` and `qemu_full` are unchanged (same outPaths), they keep BrlAPI.

brltty PRs before/after a284c4b3f7ec (qemu: add optional BrlAPI support):

| PR | target | opened | merged |
|---|---|---|---|
| #507778 | master | 2026-04-08 | 2026-04-08 |
| #515390 | master | 2026-05-01 | 2026-05-05 |
| #544333 | staging-nixos | 2026-07-21 | 2026-11-01 |
| #544358 | staging-nixos | 2026-07-21 | still open |

cc @bramd @qyliss

Disclosure: the analysis and measurements were done with Claude Code (Claude Opus 5.5); this description was written by me in French and machine-translated.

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
  - [x] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/602486
base-commit: 38e72e6955f88d6504b8cdfcc8ddf62238083bbc
