From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] fetchgit: miscellaneous tidying
Date: Mon, 30 Nov 2026 16:43:28 +0000
Message-ID: <595660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595660
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130164328.Z0tfRqrZ0hyD-PI_RNDXh0xxVK_ZHEzxuBeao1KGYtc@z>

Three changes here, bundled together because I think they're all fairly straightforward:

- Remove the `deterministic-git` script.  This isn't used anywhere in Nixpkgs and isn't exposed externally, so having it exist and duplicate code in the `nix-prefetch-git` script is just confusing.  The last place using it was dropped in feb24aa60343 (flutter: skip making Git repo deterministic, 2026-10-17) / #575372.

- Update `nix-prefetch-git` to fail loudly if someone tries to use `make_deterministic_repo` on a Git repository that uses reftables.  I can't imagine why anyone would try, at least before Git v3 is released and makes reftables the default for new repositories / clones, but failing loudly is better than having unreproducible FOD hashes.

- Add documentation for `fetchgit`'s `postCheckout` hook.  This can be used for more-or-less the same things as the `postFetch` hook, but notably is run *before* `.git` directories are deleted, meaning it's possible to run commands like `git describe` without requiring `leaveDotGit = true`.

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
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/595660
base-commit: 969c25a305919a7e24231287d73a12207a750950
