From: "Bad3r" <Bad3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] openshell: 0.0.116 -> 0.1.14; openshell-{gateway,sandbox,driver-podman}: init at 0.1.14
Date: Fri, 25 Dec 2026 13:39:41 +0000
Message-ID: <607220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607220
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225133941.PIGQHBOn3smtz0tORS9NcLj7eqCGyq5iyydkJuSQ4Lg@z>

Supersedes #569334

- Upstream release notes: https://github.com/ai-openshell/openshell/releases/tag/v0.1.14
- Upstream diff: https://github.com/ai-openshell/openshell/compare/v0.0.116...v0.1.14
- Homepage: https://docs.nvidia.com/openshell/latest/
- Z3 5.5.0 regression: https://github.com/Z3Prover/z3/issues/12280

Also adds the Podman compute driver support moved to `ai-openshell/desktop` in 0.1.14:

- `openshell-sandbox`: static runtime mounted into workload containers by OpenShell compute drivers.
- `openshell-driver-podman`: built from the `ai-openshell/desktop` commit whose `Cargo.lock` pins OpenShell v0.1.14 (no release tags in that repository).
- `openshell-gateway`: symlinks `openshell-driver-podman` into `libexec/openshell/` and runs `config preflight` with Podman selected in `postInstallCheck`.

pending: https://github.com/Bad3r/nixpkgs-review-gha/actions/runs/51796039582

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage]. 
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [x] Package update: when the change is major or breaking.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/607220
base-commit: fed93e3eaa506cc3171f896983f8a566b467dbf2
