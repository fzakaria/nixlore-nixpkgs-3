From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos/wrappers: Fix build for systems without PIE support (armv7l 32 bit)
Date: Sat, 26 Dec 2026 18:21:10 +0000
Message-ID: <607723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607723
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226182110.fIibv8MN3i-Iy36LFkQ6DWnAiZsm79vgynobHbRQ4Pw@z>

To verify this is important, run this:

```sh
env -u NIX_PATH nix build -L -f ./nixos config.system.build.securityWrappers --arg configuration '{
    nixpkgs.buildPlatform   = "x86_64-linux";
    nixpkgs.hostPlatform    = "armv7l-linux";
    fileSystems."/".device  = "/dev/sda1";
    fileSystems."/".fsType  = "ext4";
    boot.loader.grub.enable = false;
  }'
```

Before and after the last commit, and you should see the failure clearly. Relevant PRs:

- https://github.com/spotdemo4/trevpkgs/pull/1301
- https://github.com/NixOS/nixpkgs/pull/515233
- https://github.com/NixOS/nixpkgs/pull/597236
- https://github.com/NixOS/nixpkgs/issues/606625 (fixed by this PR)
- https://github.com/NixOS/nixpkgs/pull/605470

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] x86_64-linux -> armv7l-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/607723
base-commit: 644c9fba79ebb1e0decbe24cc9852ed94032f3e7
