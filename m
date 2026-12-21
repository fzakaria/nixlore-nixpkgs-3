From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] maintainers/scripts/deduplicate-for-update: init
Date: Mon, 21 Dec 2026 01:03:14 +0000
Message-ID: <605294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605294
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a soft launch of my attempt to move more skiplist responsibilities out of nixpkgs-update and into <s>the hands of the people</s> Nixpkgs.

Much of the skiplist is currently devoted to preventing duplicate PRs that target the same diff from being created via different package paths — [this sort of thing](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+calico+in%3Atitle). I have a heuristic for removing those duplicates, and I could just stick it in the nixpkgs-update infrastructure. But there will be a need for exceptions.

The exception mechanism I'm proposing is simple. Packages (or their `src`) may optionally carry an `updatesWith` passthrough attribute, a string that represents an attribute path (which should point back to the canonical version of the package). If a package is considered for an update but it has an `updatesWith` attribute on it that *doesn't* match the path, it will be dropped from consideration.

I want this whole mechanism to live in Nixpkgs so it can be evolved here as needed, and ideally so that it can be reconciled with the existing update.nix logic (which I didn't want to start breaking apart). That's why I'm adding this script.

I said ‘soft launch’ because I haven't properly documented this yet. I will, once it's been taken for a shakedown cruise. For now, this is just putting things in place so that I can then, after an appropriate waiting period, make the nixpkgs-update infrastructure depend on this script, and then quietly start telling individuals as needed about using `updatesWith` to avoid duplicate PRs and seeing how it goes. Documentation people, don't be mad. Source-code-only documentation is not my intended end state; I fully intend to make the docs great; I just don't want to spend that effort up front if it turns out that this design needs rethinking.

I'll leave this open for comments until the end of the year, and will probably self-merge in January.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/605294
base-commit: 6466c3b1d5b60f73c15b878e217944a625ca9b91
