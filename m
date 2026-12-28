From: "alejandro-angulo" <alejandro-angulo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] python3Packages.python-roborock: 7.26.1 -> 7.41.0
Date: Mon, 28 Dec 2026 03:20:01 +0000
Message-ID: <608326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608326
X-GitHub-Login: alejandro-angulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228032001.-GY0WmGwT2YMUPM51JUbdrML-mz3bmRcWAsNrajZVAw@z>

Resolves #608328

Diff: https://github.com/Python-roborock/python-roborock/compare/v7.26.1...v7.41.0

Changelog: https://github.com/Python-roborock/python-roborock/blob/v7.41.0/CHANGELOG.md

Version 7.26.1 was failing to build for me because `pycrptodome` 4 was not supported (see failing build output below). `python-roborock` loosened its `pycryptodome` constraint to accept version 4 in 7.27.0 (see this commit: https://github.com/Python-roborock/python-roborock/commit/aaea7959961f2c5382a4ebf6661ec4b77b31d88a ). I figured I might as well bump to the latest version while I'm in here.
```
❯ nix build .#legacyPackages.x86_64-linux.python314Packages.python-roborock
error: Cannot build '/nix/store/8k39jhv9sgk61b2piiiyqlyx0ws8f4gp-python3.14-python-roborock-7.26.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/1007xrlp7wcbk32ym7pdfga65601gy7d-python3.14-python-roborock-7.26.1-dist
         /nix/store/dmzmw4phknaxqni894ycqhyfg8845xzw-python3.14-python-roborock-7.26.1
       Last 25 log lines:
       > Sourcing python-namespaces-hook
       > Sourcing python-catch-conflicts-hook.sh
       > Sourcing pytest-check-hook
       > Using pytestCheckPhase
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/gkrrzbvbwa0w7hycdygi6vg5g4296cxs-source
       > source root is source
       > setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/uv.lock"
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > Executing pypaBuildPhase
       > Creating a wheel...
       > pypa build flags: --no-isolation --outdir dist/ --wheel
       > * Getting build dependencies for wheel...
       > * Building wheel...
       > Successfully built python_roborock-7.26.1-py3-none-any.whl
       > Finished creating a wheel...
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for python_roborock-7.26.1-py3-none-any.whl
       >   - pycryptodome~=3.18 not satisfied by version 4.6.0
       For full logs, run:
         nix log /nix/store/8k39jhv9sgk61b2piiiyqlyx0ws8f4gp-python3.14-python-roborock-7.26.1.drv
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/608326
base-commit: aea8a82ed4332a5dd3a99c08a0351e9d1adc1c31
