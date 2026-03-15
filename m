From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qemu: Disable pie if -static-pie/pie is broken
Date: Sun, 15 Mar 2026 11:00:29 +0000
Message-ID: <500039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500039
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260315110029.Pa1I9dLfpqk7rKqNPw9ambPVeZ4YaNs7AvLcoUMHbjw@z>

While building pkgsStatic.qemu-user for aarch64, -static-pie is broken in a way that the configure script does not detect, since it still it still compiles and links, but the resulting executable crashes at runtime. This causes PIE to still be enabled, resulting in linker errors and/or broken executables, depending on exact configuration.

Add a specific workaround to check if -static-pie/-pie (depending on isStatic) is broken, and add --disable-pie to configureFlagsArray if it is.

Works around #464805

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [X] aarch64-linux (`pkgStatic.qemu-user`, `qemu-user`, `pkgsCross.riscv64.qemu-user` `pkgsCross.riscv64.pkgsStatic.qemu-user`. Checked that the non-`pkgsStatic` ones are PIE, as a positive confirmation for the test I added.)
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [X] Tested basic functionality of all binary files, usually in `./result/bin/`. (`qemu-x86_64` from `pkgStatic.qemu-user`)
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/500039
base-commit: 7f6cf9c264f0bd874cdd48494cba89debb7f0abc
