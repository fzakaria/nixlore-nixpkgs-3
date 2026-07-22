From: "Diax170" <Diax170@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] scroll: init at 1.12.22
Date: Wed, 22 Jul 2026 19:27:48 +0000
Message-ID: <544657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544657
X-GitHub-Login: Diax170
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260722192748.wuoR4TwjxWRJlEOrg0ciTKNydibIuJkSSWvooJIJal8@z>

I'm the current maintainer of [scroll-flake](https://github.com/Diax170/scroll-flake) (originally created by AsahiRocks). I've recently created some Nix modules and commits to Nixpkgs and figured out that I can as well port [scroll](https://github.com/dawsers/scroll), a well-maintained Sway fork with a scrolling layout (similar to PaperWM) I use. ~I also plan creating a NixOS test (possibly will add to this PR) and a Home Manager module for Scroll a bit later.~

Edit: I added a basic test mostly copy/pasted from Sway test.

Edit 2: There's a Home Manager module in scroll-flake, just with some options missing, so I'll open a PR to home-manager too

To scroll-flake users: scroll-flake will continue to function mainly because of the git release. The release I'm PRing here is the stable one.

Also see https://github.com/dawsers/scroll/discussions/236

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/544657
base-commit: 8f8c863f709180757a5eb84a0eb7cbdcc75abe22
