From: "offlineartisan" <offlineartisan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wavelib: 0-unstable-2025-12-12 -> 0-unstable-2026-12-22
Date: Tue, 22 Dec 2026 19:20:22 +0000
Message-ID: <606076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606076
X-GitHub-Login: offlineartisan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bump wavelib to new package version to take advantage of performance improvements. You can see below the proof of the benchmarks and bit exact telemetry.

| Transform | `x86_64-linux` Nix `stdenv` (`7f61bf59` → `47adc9d8`) | Speedup | `aarch64-darwin` M4 Clang 17 (`7f61bf59` → `47adc9d8`) | Speedup | M4 Output Diff |
|---|---:|---:|---:|---:|---|
| DWT round-trip (`db4`, N=1024, J=4) | 14.94 → 5.99 µs | **2.49×** | 9.46 → 2.42 µs | **3.91×** (5.29× fwd) | `0.000e+00` (0 ULP) |
| DWT round-trip (`sym4`, N=65536, J=5) | 1386.62 → 538.39 µs | **2.58×** | 608.88 → 142.17 µs | **4.28×** (6.10× fwd) | `0.000e+00` (0 ULP) |
| MODWT round-trip (`db4`, N=1024, J=4) | 57.35 → 21.50 µs | **2.67×** | 84.38 → 9.46 µs | **8.92×** (17.78× fwd) | `0.000e+00` (0 ULP) |
| MODWT round-trip (`db4`, N=65536, J=4) | 3486.28 → 1354.76 µs | **2.57×** | 5842.25 → 664.29 µs | **8.79×** (16.86× fwd) | `0.000e+00` (0 ULP) |
| Forward SWT (`db4`, N=1024, J=4) | 54.86 → 11.52 µs | **4.76×** | 24.42 → 4.79 µs | **5.10×** | `0.000e+00` (0 ULP) |
| Forward SWT (`db4`, N=65536, J=4) | 3564.25 → 694.67 µs | **5.13×** | 1693.33 → 273.62 µs | **6.19×** | `0.000e+00` (0 ULP) |

Upstream diff: https://github.com/rafat/wavelib/compare/7f61bf592f3c470b2a7d8199431fde821d7253ac...47adc9d8606d537b5e79da198dd9319f876d0147

cc @rowanG077

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy]. (Commit & benchmark harness assisted by Antigravity / Gemini Neon; PR description written by human author.)
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux (`nix-build -A wavelib` via `qemu-aarch64`)
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] `doCheck` / `checkPhase` (`Bin/Release/wavelibLibTests`, 13/13 suites) passed on `x86_64-linux` and `aarch64-linux`.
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
[nixos/tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/606076
base-commit: ba5310b8f44395b1de146f0a0712af75ee44aca5
