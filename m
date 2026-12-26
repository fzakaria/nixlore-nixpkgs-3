From: "malte-v" <malte-v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] libguestfs-appliance-nix: init
Date: Sat, 26 Dec 2026 18:36:53 +0000
Message-ID: <607728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607728
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226183653.2sM6BOK9Dw7ULA2VcXJ1cC37GWgyx5BaUTweJjSXFvk@z>

Merry Christmas!!

This adds a libguestfs appliance built from Nix packages, enabling aarch64 support for libguestfs. I've used https://github.com/NixOS/nixpkgs/pull/507367 as a starting point but decided to abandon the 9p-based approach. My reasoning was that the appliance mounts untrusted images, which makes it somewhat risky to give it full read access to the Nix store.

The present approach just takes the upstream list of packages for the appliance and copies their closure into an ext2 image. The only other two ingredients needed for the appliance rootfs are an init script and a udev rule, also just copied from upstream.

The resulting appliance is about 1G, so it can be built by Hydra. It passes the vast majority of tests in the upstream test suite on aarch64.

I would appreciate if someone could test on x86 as I don't have access to an x86 machine.

This also contains https://github.com/NixOS/nixpkgs/pull/603203, might be easier to merge that first.

Assisted-by: Claude Code (claude-opus-5-5)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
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

cc @lukts30 @illustris

---
GitHub: https://github.com/NixOS/nixpkgs/pull/607728
base-commit: 54e1091c25299949eb0f41b423740f917d9bb92e
