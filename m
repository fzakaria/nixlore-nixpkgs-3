From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] coreboot-rom: init, coreboot-toolchain 26.09 -> 26.12, coreboot-utils use the same source
Date: Fri, 01 Jan 2027 15:03:57 +0000
Message-ID: <610183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610183
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101150357.M77FL2D3QpgPSjFk0ODI9WwWUfVfTRxUcjxyYMzuo9w@z>

- Provide support for building coreboot ROM files using similar `KConfig` interface to Linux (or supplying full/mini config)
  - Comes with a full integration test that tests `coreboot -> grub -> NixOS` functionality.
  - `cbfs-add` utility for ROM modifications
  - `grub2-elf` standalone/embedded derivation used as a coreboot payload
- Update toolchain to `26.12` - https://blogs.coreboot.org/blog/2026/12/24/announcing-coreboot-26-12/
- Use the same source for `coreboot-utils`
- Add myself as maintainer

Marking as draft till `virtualisation.qemu.diskInterface = "ahci";` lands
- from ~https://github.com/NixOS/nixpkgs/pull/605056~ https://github.com/NixOS/nixpkgs/pull/607912
- Also contains https://github.com/NixOS/nixpkgs/pull/265418 an old PR of mine which added coreboot support to grub2 derivation but now is reduced to just a wrapper package

Tested on real hardware as well, see companion flake https://github.com/sorki/my-little-coreboot (can be used to test the PR as it runs the NixOS test from here and two more).

cc @jmbaur @felixsinger @me-and (thanks for the release tarball [PR](https://github.com/NixOS/nixpkgs/pull/603757)!) @tomfitzhenry

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/610183
base-commit: fae7f96a72664c5a501c009bb0ba136217c44326
