From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] petsc: 3.25.5 -> 3.26.2; bulk upgrade of petsc related packages
Date: Tue, 22 Dec 2026 14:24:11 +0000
Message-ID: <605994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605994
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222142411.BgRuDfmMrHb9ng6PNU1NzY5hF8Gj10iMFPyDBgZ3ouk@z>

Depends on #605993

### Package updates & packaging changes

- `kahip`: `3.23` -> `3.33` ([changelog](https://github.com/KaHIP/KaHIP/releases/tag/v3.33))
  - `postPatch`: substitute `@CMAKE_INSTALL_FULL_INCLUDEDIR@` / `@CMAKE_INSTALL_FULL_LIBDIR@` in `lib/kahip.pc.in` and `parallel/parallel_src/parhip_interface.pc.in` (#144170)
- `petsc`: `3.25.5` -> `3.26.2` ([changelog](https://petsc.org/release/changes/326/))
  - `withHypre ? withCommonDeps && mpiSupport && (scalarType == "real")` + matching `assert` (`hypre` is built for real scalars only; fixes `scalarType = "complex"` / `fenics-dolfinx.tests.complex`)
- `slepc`: `3.25.2` -> `3.26.1` ([changelog](https://slepc.upv.es/release/documentation/changes.htm))
- `python3Packages.fenics-ufl`: `2026.1.0` -> `2026.3.0` ([changelog](https://github.com/FEniCS/ufl/releases/tag/2026.3.0))
- `python3Packages.fenics-basix`: `0.11.0` -> `0.12.0` ([changelog](https://github.com/FEniCS/basix/releases/tag/v0.12.0))
- `python3Packages.fenics-ffcx`: `0.11.0` -> `0.12.0` ([changelog](https://github.com/FEniCS/ffcx/releases/tag/v0.12.0))
  - Drop `pythonRelaxDeps = [ "fenics-ufl" ]`
- `dolfinx` / `python3Packages.fenics-dolfinx`: `0.11.0.post0` -> `0.12.0` ([changelog](https://github.com/FEniCS/dolfinx/releases/tag/v0.12.0))
  - `dolfinx`: migrate `DOLFINX_ENABLE_*` from `lib.cmakeBool` to `lib.cmakeFeature` (`"ON"`/`"OFF"`), fix `DOLFIN_ENABLE_PARMETIS` -> `DOLFINX_ENABLE_PARMETIS`, enable `DOLFINX_ENABLE_HDF5 = "ON"`, set `DOLFINX_ENABLE_SUPERLU_DIST = "OFF"` (`FindSuperLU_DIST.cmake` requires `SuperLU_DIST >= 9.4.0` with `HAVE_PARMETIS`)
  - `fenics-dolfinx`: drop `pythonRelaxDeps = [ "fenics-ufl" ]`, add `mpi4py` to `build-system`, add `networkx` and `packaging` to `nativeCheckInputs`
- `python3Packages.firedrake-rtree`: init at `2026.3.0` ([homepage](https://github.com/firedrakeproject/firedrake-rtree))
  - Rust + `rustPlatform.maturinBuildHook` (`cffi` bindings); remove wheel-root `site-packages/{LICENSE,README.md}` in `postInstall`
- `python3Packages.petsctools`: `2026.0` -> `2026.1` ([changelog](https://github.com/firedrakeproject/petsctools/releases/tag/2026.1))
- `python3Packages.pyadjoint-ad`: `2026.9.0` -> `2026.10.0` ([changelog](https://github.com/dolfin-adjoint/pyadjoint/releases/tag/2026.10.0))
- `python3Packages.mpi-pytest`: `2025.7` -> `2026.0` ([changelog](https://github.com/firedrakeproject/mpi-pytest/releases/tag/2026.0))
  - Drop `v` prefix from `src.tag` and `meta.changelog`
- `python3Packages.firedrake-ufl`: `2025.3.0` -> `2026.2.1` ([changelog](https://github.com/FEniCS/ufl/releases/tag/2026.2.1))
- `python3Packages.firedrake-fiat`: `2026.4.0` -> `2026.10.1` ([changelog](https://github.com/firedrakeproject/fiat/releases/tag/2026.10.1))
- `python3Packages.firedrake`: `2026.4.1` -> `2026.10.0` ([changelog](https://github.com/firedrakeproject/firedrake/releases/tag/2026.10.0))
  - `postPatch`: update `"petsc4py==3.25.0"` -> `"petsc4py==3.26.0"`
  - `build-system`: add `firedrake-rtree`, `petsctools`
  - `dependencies`: add `firedrake-rtree`, make `islpy` unconditional (not Darwin-only)
  - `pythonRelaxDeps`: add `"fenics-ufl"`, `"firedrake-fiat"`, `"islpy"`

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/605994
base-commit: 64cea1727c8da0e65b034420d84bb83ea23da8bc
