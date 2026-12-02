From: "fractuscontext" <fractuscontext@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] fex: build DLLs for ARM64 Wine
Date: Wed, 02 Dec 2026 08:35:35 +0000
Message-ID: <596488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596488
X-GitHub-Login: fractuscontext
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202083535.Jh1NDYvo2QfA3IrZuhrOmV3cXy-08HIifjQQ8KMucsU@z>

Builds FEX's x86 emulator DLLs for ARM64 Wine from the existing `fex` package: `libarm64ecfex.dll` for x86_64 programs and `libwow64fex.dll` for 32-bit ones. `fex.dlls` has both.

~~This PR adds fex-dlls, which builds FEX's x86 emulator DLLs for ARM64 Wine on aarch64-darwin. Wine loads libarm64ecfex.dll to run x86_64 programs through ARM64EC, and it loads libwow64fex.dll to run 32-bit x86 programs through WoW64, in place of Windows' xtajit64.dll and xtajit.dll.~~

This package is written for aarch64-darwin Wine from #596152, to make it run x86_64 programs natively through ARM64EC; It is created as a new package, since FEX's Linux emulator (FEXBash and FEXInterpreter) is aarch64-linux only, FEX supports only Linux and Windows hosts, and building on macOS requires a different toolchains.

Carries https://github.com/FEX-Emu/FEX/pull/6230, without which the DLLs crash on macOS.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/596488
base-commit: ab68999a9f371cad6ae8edefa641ccd4794db8e9
