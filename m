From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] colmapWithCuda: enable CUDA in Ceres for dense bundle adjustment
Date: Wed, 23 Dec 2026 17:31:06 +0000
Message-ID: <606553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606553
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related to #571610

`colmapWithCuda` → `ceres-solver.override { inherit cudaSupport cudaPackages; }`

Assisted-by: OpenAI Codex (GPT-6.3-astra) · Nix · Python · C (LD_PRELOAD) · Google Colab CLI

`c1c1647dbed4` + patch · COLMAP 4.1.1 · Ceres 2.2.0 · CUDA 13.5 · Tesla T4 (sm_75) · 580.82.07

`colmap bundle_adjuster --BundleAdjustment.backend CERES` · 52 images · 48 points · 2,496 observations

| `--BundleAdjustmentCeres.use_gpu` | `cusolverDnDpotrf` | `cusolverDnDpotrs` | Max error (px) |
| --- | ---: | ---: | ---: |
| 0 | 0 | 0 | < 1e-4 |
| 1 | 11 | 11 | < 1e-4 |
```console
100% tests passed out of 150
PASS fixed gpu False traced True
PASS fixed gpu True traced False
Points 48 observations 2496 max error (px) 4.042646743512986e-09
factor calls 11
solve calls 11
PASS fixed gpu True traced True
```
**Sparse solvers (Ceres 2.2.0)**
```console
Requested to use GPU for bundle adjustment, but Ceres was compiled without cuDSS support. Falling back to CPU-based sparse solvers.
```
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
GitHub: https://github.com/NixOS/nixpkgs/pull/606553
base-commit: cd15221ff7b42bb14f8b445b096d946af382b181
