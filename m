From: "FabianRig" <FabianRig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fsearch: 0.2.3 -> 0.3.3
Date: Wed, 23 Dec 2026 21:25:40 +0000
Message-ID: <606646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606646
X-GitHub-Login: FabianRig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223212540.m1kkfa5a8H-6_oNGQKM9DmlEiHgQTn9KuV--R8wK8fc@z>

Bump FSearch from 0.2.3 (2023) to the recent 0.3.3. Release notes: https://github.com/cboxdoerfer/fsearch/blob/0.3.3/NEWS

The update bot fails because of a missing dependency. Therefore, this PR includes itstool (necessary for yelp help). See https://nixpkgs-update-logs.nixos.org/fsearch/2026-12-14.log.

Enable upstream tests. Change rev to tag.

There are two upstream issues which affect i686 and cross compilation / musl:
- https://github.com/cboxdoerfer/fsearch/issues/757
- https://github.com/cboxdoerfer/fsearch/issues/736

Claude Code with Opus 5.5 assisted in the troubleshooting and searching for upstream issues. It made the necessary changes to package.nix. It built the package, ran nixpkgs-review. I reviewed the changes and checked the result.

I tested FSearch with a local override. Text in commit and PR by me.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/606646
base-commit: cb74fcb2538030e0f5848b0d43d7b319bc614807
