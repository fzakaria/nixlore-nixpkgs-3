From: "curoky" <curoky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ghostscript: fix static builds
Date: Fri, 25 Dec 2026 15:54:29 +0000
Message-ID: <607271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607271
X-GitHub-Login: curoky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Static builds such as `pkgsCross.musl64.pkgsStatic.ghostscript_headless` fail during `buildPhase` when linking `sobin/libgs.so.*`:

```
crtbeginT.o: relocation R_X86_64_32 against hidden symbol `__TMC_END__' can not be used when making a shared object
```

When targeting a static host (`stdenv.hostPlatform.isStatic`):
- Default `dynamicDrivers` to `!stdenv.hostPlatform.isStatic`.
- Omit `"so"` from `buildFlags` and use `installTargets = [ "install" ]` instead of `soinstall`.
- Skip the `gsc -> gs` symlink in `postInstall` (static `install` already installs `bin/gs`) and the `$out/bin/gsx --version` check in `installCheckPhase` (only produced by shared builds).

Native non-static builds are unaffected.

Verification:
- Confirmed native `ghostscript` and `ghostscript_headless` `drvPath` are identical (0 native rebuilds).
- Built `pkgsCross.musl64.pkgsStatic.ghostscript_headless` from source; full `installCheckPhase` (rendering all `.ps`, `.eps`, and `.pdf` examples) passed, and `$out/bin/gs --version` outputs `10.08.1`.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/607271
base-commit: 7c2ec3fc1cf8dfb448e43b741dd8cfec308936c0
