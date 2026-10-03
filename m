From: "curoky" <curoky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] _7zz: fix static Linux build
Date: Sat, 03 Oct 2026 02:00:50 +0000
Message-ID: <569640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569640
X-GitHub-Login: curoky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261003020050.bwumFfgKwJp-iEtG6SG3-qALIj5Jv0JWctAT-vPE6i4@z>

Static Linux stdenvs inject `-static` into linker flags, while `_7zz` also builds Format7zF as a shared library with `-shared`. With GCC 16 this makes the linker select `crtbeginT.o` and fail with a relocation error against `__TMC_END__`.

Skip building and installing Format7zF only for static Linux targets. The standalone `7zz` executable remains available, while non-static targets continue to provide `7z.so`. The `lib` output is intentionally retained for interface stability, but is empty on static Linux.

Validation:
- built `pkgsCross.musl64.pkgsStatic._7zz` (26.06) from scratch
- cross-built `pkgsCross.aarch64-multiplatform-musl.pkgsStatic._7zz` (26.06)
- verified both executables are static ELF files with no dynamic section
- passed the x86_64 static `passthru.tests.version` test
- passed a `.7z` create/extract round-trip smoke test
- verified the native Linux derivation is unchanged and still installs `7z.so`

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
GitHub: https://github.com/NixOS/nixpkgs/pull/569640
base-commit: aeef614cb43c12eb86ecef3b4fdedb14fc25d32e
