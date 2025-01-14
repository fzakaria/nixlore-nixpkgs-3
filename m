From: "rc-zb" <rc-zb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] racket: add package system support
Date: Tue, 14 Jan 2025 12:09:56 +0000
Message-ID: <373716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373716
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250114120956.G6zF55WM6d5Y9Mb4S_5FhUmS8_yBwAOTveufztMia4c@z>

Follows #375992.
Integrate the [package system](https://docs.racket-lang.org/pkg/index.html) of Racket with Nixpkgs.

## TODOs

1. Pass `racket-test`.
   Current problems:
   - Fail to write to `$out/share/doc/racket/acks/blueboxes.rktd`
3. Build the full distribution upon `racket-minimal` and the package system.
4. Add more packages.

## Limitations

- To reduce time & space and gain power from the substitutes, it would be best if each Racket package were built separately like most of other packages in Nixpkgs. However, circular dependence, which is illegal for Nix early in evaluation time but accepted by Racket as long as they does not actually reference mutually in the code level (and for docs, even code level circles are allowed), is so common among these packages. As a result, `racket.makePackage` in this PR merely re-packs the original package into some canonical places, and it's the end user oriented `racket.buildPackages` and its [tethered](https://docs.racket-lang.org/raco/tethered-install.html) variant `racket.withPackages` that actually build them.
- The [layered installation](https://docs.racket-lang.org/raco/layered-install.html) mechanism of Racket is integrated with the package build system. However, since we can't get the complete list of transitive dependencies inside stdenv, only direct dependencies specified as `buildInputs`, `depsHostHost` and their `propagated` variants are included as layers.

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/373716
base-commit: 1417b54b9c5f208fb6c5a8c08f80984f29416759
