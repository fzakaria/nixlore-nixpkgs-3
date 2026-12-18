From: "mael-queau" <mael-queau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] pumpkin: Fix misconfigured source version
Date: Fri, 18 Dec 2026 16:34:44 +0000
Message-ID: <604293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604293
X-GitHub-Login: mael-queau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218163444.98fkBwuxd7XuQOSZkMYEzXUByJzGOPInLlrpxBlmmqM@z>

When using Pumpkin-MC and trying to get it configured on my NixOS machine, I kept running into errors related to Minecraft world version mismatches, and the server kept running on an older version of Minecraft, which didn't match the version in nixpkgs.

I looked into the package code here, and noticed that for the last two version bumps, only its version attribute had been updated, but that the actual source version that was fetched when building the package hadn't been updated with it.

So I tried updating it in order to have the two versions up-to-date and synced up, and did some work to adapt the package in order for it to build correctly. I mainly looked at the source repo's `flake.nix` and reproduced their logic here, and used it for a bit in addition to running the necessary tests. I also tested the `services.pumpkin` NixOS integration.

As a side-note, I have taken the liberty to delete a few comments that weren't present in their `flake.nix` in order not to give future maintainers the impression that they represented a decision made specifically for building within nixpkgs.

This is my first time contributing here so I'd love any feedback you could give me, but I hope I did everything correctly!

I've gone ahead and added myself as a maintainer as well, if that's okay with you.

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
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/604293
base-commit: 3e4d0366626316f2af05f5ffd47e8dd306f2a9d4
