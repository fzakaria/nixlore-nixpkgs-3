From: "0x48piraj" <0x48piraj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] cef-binary: patch ANGLE libraries only before CEF 152
Date: Thu, 08 Oct 2026 22:13:18 +0000
Message-ID: <571896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571896
X-GitHub-Login: 0x48piraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261008221318.3z9_gSRkZ2F80vPn-JeFer-LIt12fueMguQhct_o5gs@z>

`cef-binary`'s `installPhase` patches `Release/libEGL.so` and `Release/libGLESv2.so` unconditionally but CEF's Linux archives no longer contain them. Every archive from 152.0.9 and 154.0.26 on fails to build:
```
patchelf: getting info about 'Release/libEGL.so': No such file or directory
```
Since CEF 151 the two libraries are stubs that Chromium never loads because Chromium links ANGLE statically into `libcef.so` from M151 on. CEF stopped shipping them on 2026-09-22 (chromiumembedded/cef@07f67cd on the 152 branch, chromiumembedded/cef@6f20cc7 on 154). nixpkgs-update is stuck at 152.0.7 in #554319 for the same reason.

The two `patchelf` calls now sit behind a `withAngleLibs` argument.

- By default it is true for CEF versions before 152. The default comes from `finalAttrs.version` so a package that moves to another CEF through `overrideAttrs` gets the right value (for example karere in #592630).
- There is no check for the files. Setting `withAngleLibs = true` on an archive without them still fails the build.
- `obs-studio` sets `withAngleLibs = true` in its own commit. Its CEF 7871 is versioned by branch number and still ships both libraries.
- The default stays at 151.3.16 and its output is unchanged. The update to CEF 156 moves to a follow-up PR.

cc @puffnfresh

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  The output of `cef-binary` 151.3.16 is unchanged (same `nix hash path` as cache.nixos.org's): its dependents rebuild because the derivation changed, against the same files.
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

How it was checked, on x86_64-linux with the sandbox on:

- `nixfmt --check` passes for the three changed files.
- `cef-binary` evaluates on x86_64-linux and aarch64-linux.
- `nix hash path` returns `sha256-VHfepM1L2lEpzXlTOsev99eJ0fFvtHLfUqGD+TtW5+c=` for `cef-binary` 151.3.16 from master and from this branch.
- `cef-binary.overrideAttrs` to 156.0.7 builds with no `libEGL.so` in the output. On master it fails with the error above.
- `withAngleLibs = true` on 156.0.7 fails on the missing `libEGL.so`. `withAngleLibs = false` on 151.3.16 builds.
- The CEF builds of obs-studio (7871), jcef (150.0.14), bolt-launcher (141.0.7), linux-wallpaperengine (135.0.17), readest and graphite (151.3.16 through `overrideAttrs`) all pass.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/571896
base-commit: a31747739626adeef38256f90f91ca275b4e0f3b
