From: "flaviut" <flaviut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vtk: fix build compatibility with OCCT 8
Date: Fri, 25 Dec 2026 18:05:07 +0000
Message-ID: <607326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607326
X-GitHub-Login: flaviut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225180507.Y_JRjbY_EsZwe9fu60QV7YVko7Bzwu_s_lqL97ASnwY@z>

This is a step in getting FreeCAD 26.3 packaged with the proper OCCT 8 release, which is what the upstream FreeCAD project ideally expects to get and has a lot of important improvements.

Related, https://github.com/NixOS/nixpkgs/pull/597281

## Before
```console
$ nix-build --no-out-link -E 'with import ./. {}; vtk.override { opencascade-occt = opencascade-occt_8; }'
...
Building CXX object IO/OCCT/CMakeFiles/IOOCCT.dir/vtkOCCTReader.cxx.o
/build/VTK-9.5.2/IO/OCCT/vtkOCCTReader.cxx:29:10: fatal error: Standard_PrimitiveTypes.hxx: No such file or directory
compilation terminated.
...
make: *** [Makefile:197: vtkOCCTReader.cxx.o] Error 2
```
## After
```console
$ nix-build --no-out-link -E 'with import ./. {}; vtk.override { opencascade-occt = opencascade-occt_8; }'
...
Building CXX object IO/OCCT/CMakeFiles/IOOCCT.dir/vtkOCCTReader.cxx.o
...
Running phase: installPhase
```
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/607326
base-commit: 11d7107f92c6c9c8b8fd918e2577e320eaba13d9
