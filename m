From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nilaway: 0-unstable-2025-03-07 -> 0-unstable-2026-12-13 (+ cleanup)
Date: Mon, 14 Dec 2026 13:30:16 +0000
Message-ID: <602321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602321
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Updated from a [2025-03-07 commit](https://github.com/uber-go/nilaway/commit/19305c7c699bd0d370acd26d6769df1d7af8fb29) to a [2026-12-13 commit](https://github.com/uber-go/nilaway/commit/e1d86f105b6d1df2557354f64289c69d4c257964).
  `nix-update -u` didn't seem to change `vendorHash`, perhaps it should be fixed in the update script, or a custom update script made for this package? Since I with the setup from bc27bb53bd568b54b56800e49ca4496ccecf65c7 updates that change the `vendorHash`, basically any which update `go.mod` will fail.
  I can try to work on this if wanted.
- Enabled auto-updates on unstable commits, since the nilaway project doesn't seem to have any releases.
- Cherry picked @06kellyjac's cleanup commit from [the predecesor PR #565034](https://github.com/NixOS/nixpkgs/pull/565034).
- 718ebbe6690c85205b34c3644bb95b868db24a91 is kind of 8c90898cae4d773befec87ce561ece0a43c16dec but without the `vendorHash` change, since I didn't see it change, even when I rebuilt it.

Closes https://github.com/NixOS/nixpkgs/pull/565034

## Things done

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].
- Built on platform:
  - [X] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/602321
base-commit: f2557280ac29beb08fcfc91c3431ee939f198f34
