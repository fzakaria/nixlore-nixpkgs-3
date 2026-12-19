From: "fernando-villalba" <fernando-villalba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nix-trek: init at 0.1.0
Date: Sat, 19 Dec 2026 15:10:42 +0000
Message-ID: <604697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604697
X-GitHub-Login: fernando-villalba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219151042.90V6p9clJ7pB_ZJdTn4JsI7DT_ibRrGP1Qo99WvaMWo@z>

nix-trek is an observability tool that does the work of various Nix tools at greater speeds (see the benchmarks in the README) and from a single pane of glass. nix-trek does not hide Nix functionality: it lets you see how each view and action is done with the equivalent Nix command. Homepage: https://github.com/fernando-villalba/nix-trek

The main reason I created nix-trek is that, while learning Nix, the sprawl of commands and the lack of visualisation made it a lot more difficult to understand than it should have been. For example, navigating the store, comparing and seeing how roots relate to each other, and the different types of roots and paths and visualising them was possible, but required multiple commands, and some of them made the output a little difficult to understand. nix-trek was designed to solve that. It can be used by novices and experts alike to view and understand the store and Nix configuration all in one place.

nix-trek comes with a TUI and a CLI component. The CLI can be used with scripts to speed up many common tasks done with Nix commands.

nix-trek was written with Claude Code assistance, as stated in [AI.md](https://github.com/fernando-villalba/nix-trek/blob/main/AI.md) (so was this PR, except for the description here). I am the author and I will be maintaining it. It was tested extensively on aarch64-linux and aarch64-darwin, and occasionally on x86_64-linux. I am submitting it to nixpkgs now so people can install it without having to trust a third-party cache or build it on their machine, which would limit the number of people who use it and give feedback to continuously improve the tool.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/604697
base-commit: f9bc631c9b7b73a2fce3dcd20010a0a1d16dcf50
