From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] lixPackageSets: remove conditionals for versions no longer in nixpkgs
Date: Tue, 15 Dec 2026 22:23:33 +0000
Message-ID: <602979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602979
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215222333.TwujUmGl0l6Yv6jsf4oG0-jX5qBqJavfxyIXunxCFGs@z>

the lix packaging code has a *ton* of handling for old versions that are no longer relevant to nixpkgs. this is a bit of cleanup to drop a bunch of those conditionals and handling where they're no longer particularly relevant. as far as we are aware, this should change no behavior, but it does cause rebuilds in some places where avoiding them would've just led to less-readable code.

the first N-2 commits are all broken up w.r.t. each conditional, such that each commit deals with one kind of conditional, and may include jumping across files. the last two "drop trivial conditionals" commits just knock out assorted ad-hoc `versionAtLeast`/`versionOlder` that should be easy to verify in isolation.

feel free to nitpick or ask us to drop any change here; it's all very stylistic in nature and we're happy to make any adjustments. mostly we just found that dropping this old code made it easier for *us* to read this packaging code, but the maintainers being able to, well, maintain it is certainly higher priority.

aside: now that 2.96 has been out for a while, maybe `latest` should point to that?

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/602979
base-commit: 0c903b320ec5a9fd16303b897e7a0b92a6b36ffd
