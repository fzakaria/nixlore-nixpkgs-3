From: "Bad3r" <Bad3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] openshell: 0.0.116 -> 0.1.15, openshell-{gateway,sandbox,driver-podman}: init at 0.1.15
Date: Fri, 25 Dec 2026 13:39:41 +0000
Message-ID: <607220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607220
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225133941.nf8bPWxwwdkiQ1lQtFZU0EmpJL5tlh4Y_jVhoHywzso@z>

Supersedes #569334

Updates `openshell` from 0.0.116 to 0.1.15 and adds the gateway, sandbox runtime and Podman driver for Linux. All four packages use the same release version.

- [OpenShell v0.1.15 release notes and upgrade instructions](https://github.com/ai-openshell/openshell/releases/tag/v0.1.15)
- [Changes since v0.0.116](https://github.com/ai-openshell/openshell/compare/v0.0.116...v0.1.15)
- [OpenShell documentation](https://docs.nvidia.com/openshell/latest/)

The CLI, gateway and static sandbox runtime share the OpenShell source and Cargo hash. The gateway builds without anonymous telemetry. The CLI and gateway use Z3 5.4.1 because of a [solver regression in Z3 5.5.0](https://github.com/Z3Prover/z3/issues/12280).

The Podman driver comes from [ai-openshell/desktop v0.1.15](https://github.com/ai-openshell/desktop/tree/v0.1.15). Its [Cargo.lock](https://github.com/ai-openshell/desktop/blob/v0.1.15/Cargo.lock) pins the same OpenShell commit as the gateway. The gateway installs a symlink to the driver under `libexec/openshell/` and runs `config preflight` with Podman selected during its install check.

On x86_64-linux, all four packages built with `nixpkgs-review`. In a disposable VM, all four binaries reported 0.1.15 and printed their help text. The gateway passed Podman preflight. This check did not launch a workload.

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
base-commit: 5cb19556d055bb3b8a4acf88b979f8df13e4a636
