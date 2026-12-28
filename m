From: "bodharma" <bodharma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.fhirpy: relax flit-core
Date: Mon, 28 Dec 2026 15:31:05 +0000
Message-ID: <608538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608538
X-GitHub-Login: bodharma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228153105.EDur5cqvP-yW8xHuQqMmE4OYnnpO1C8pyiwOohQ8KaI@z>

Tracking: #607761

> Most of the failure can be dealt with `pythonRelaxBuildSystem = [ "flit-core" ];` or using `flit-core_3`

https://github.com/beda-software/fhir-py/blob/v2.3.3/pyproject.toml#L1-L3
```text
ERROR Unmet dependencies:
        flit_core<4,>=3.2
                wanted: <4,>=3.2
                found: 4.2.0
```
```text
pythonRelaxBuildSystemHook: relaxing build requirement: 'flit_core >=3.2,<4' -> 'flit_core'
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage]. (`nixpkgs-review pr 608538 --package python3Packages.fhirpy`, `x86_64-linux`)
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
  - [x] pytest with Python 3.14 / Flit 4.2.0 (`nix-build --no-out-link -A python3Packages.fhirpy`):
    - `x86_64-linux`: 151 passed, 93 deselected (NixOS, sandbox enabled)
    - `aarch64-linux`: 151 passed, 93 deselected (native ARM64 OrbStack container, sandbox enabled)
    - `aarch64-darwin`: 151 passed, 93 deselected (native macOS, sandbox enabled)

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

Automation disclosure (applying the edit from #607761 and verifying it): OpenAI Codex (GPT-6).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/608538
base-commit: fbd4672f7a8d001828190e30cee08289e483ee47
