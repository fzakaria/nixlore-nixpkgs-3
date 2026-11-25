From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] paraview: fix build with libc++ 22
Date: Wed, 25 Nov 2026 14:35:18 +0000
Message-ID: <593101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593101
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261125143518.iXyjlEvH1emZRfWNF26i6YgFqDTPzykIEJ5fyj63vUo@z>

## Description

paraview has recently started failing on aarch64-darwin. Hydra shows failures on Nov 23 and Nov 24. Linux is not affected.

**Trigger:** libc++ 22 requires `T` to be a complete type for `std::vector<T>`. A forward declaration is no longer enough. Linux uses libstdc++, which is more lenient here, so paraview and vtk still build there.

I collected all errors at once with `ninja -k 0`. Exactly two headers are affected:

- **paraview:** `Utilities/VisItBridge/databases/readers/OpenFOAM/visit_vtkOpenFOAMReader.h` uses `std::vector<vtkStdString>`, but only forward-declares `vtkStdString`.
- **vtk:** The installed header `IO/Geometry/vtkOpenFOAMReader.h` uses `std::vector<vtkSmartPointer<vtkUnsignedCharArray>>`, but does not include `vtkSmartPointer.h`. vtk itself still builds, because its own `.cxx` file includes that header first. paraview's generated wrappers include only this header and fail on it. The header is still unchanged in VTK 9.6.0 and on VTK master.

## Changes

- **vtk:** The missing `#include "vtkSmartPointer.h"` is added, on darwin only, for vtk 9.5 and 9.6.
- **paraview:** The forward declaration of `vtkStdString` is replaced by `#include <vtkStdString.h>`, on all platforms.

## Rebuilds

- darwin: 42 packages, including vtk, paraview, itk, pcl, parmmg, optiland and 12 Python packages each for 3.13 and 3.14.
- Linux: vtk is not rebuilt, only paraview and the packages that depend on it.

## Tested (aarch64-darwin)

- vtk 9.5.2 and paraview 6.0.1 build.
- I could not do a start test of the GUI, as there was no graphical session (SSH only).

The vtk fix actually belongs upstream at Kitware. As soon as it has been adopted there, the darwin patch can be dropped with the next VTK update.

Found during the darwin review of #591727 (c-blosc2 update). The failure is unrelated to it and also occurs on master.

ZHF: #584347
cc @guibert @qbisi

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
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

AI disclosure: AI assistance was used in investigating and creating this fix. The bug analysis, the changes and the test results were reviewed.

This description was written by me in German and machine-translated.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/593101
base-commit: bb79dab4b1b60e3d846f706001db277f66d0c522
