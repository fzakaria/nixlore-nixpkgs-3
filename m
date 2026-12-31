From: "harryr307" <harryr307@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pywalfox: failure to build
Date: Thu, 31 Dec 2026 16:32:51 +0000
Message-ID: <609892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/609892
X-GitHub-Login: harryr307
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

after trying to update to unstable i get this pywalfox build error: error: Cannot build '/nix/store/7xih0x4656sfrnkhhkn3xivih34p2yr9-pywalfox-native-2.9.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/548ycqw5cb460ij01a89wzfnc1j0mcmk-pywalfox-native-2.9.0
         /nix/store/w98lwqcns3c0qmf248f1vp01pqnylanf-pywalfox-native-2.9.0-dist
       Last 25 log lines:
       > Running phase: fixupPhase
       > shrinking RPATHs of ELF executables and libraries in /nix/store/w98lwqcns3c0qmf248f1vp01pqnylanf-pywalfox-native-2.9.0-dist
       > checking for references to /build/ in /nix/store/w98lwqcns3c0qmf248f1vp01pqnylanf-pywalfox-native-2.9.0-dist...
       > patching script interpreter paths in /nix/store/w98lwqcns3c0qmf248f1vp01pqnylanf-pywalfox-native-2.9.0-dist
       > shrinking RPATHs of ELF executables and libraries in /nix/store/548ycqw5cb460ij01a89wzfnc1j0mcmk-pywalfox-native-2.9.0
       > checking for references to /build/ in /nix/store/548ycqw5cb460ij01a89wzfnc1j0mcmk-pywalfox-native-2.9.0...
       > patching script interpreter paths in /nix/store/548ycqw5cb460ij01a89wzfnc1j0mcmk-pywalfox-native-2.9.0
       > stripping (with command strip and flags -S -p) in /nix/store/548ycqw5cb460ij01a89wzfnc1j0mcmk-pywalfox-native-2.9.0/lib /nix/store/548ycqw5cb460ij01a89wzfnc1j0mcmk-pywalfox-native-2.9.0/bin
       > Rewriting #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14 to #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11
       > wrapping `/nix/store/548ycqw5cb460ij01a89wzfnc1j0mcmk-pywalfox-native-2.9.0/bin/pywalfox'...
       > Executing pythonRemoveTestsDir
       > Finished executing pythonRemoveTestsDir
       > Running phase: installCheckPhase
       > no Makefile or custom installCheckPhase, doing nothing
       > Running phase: pythonCatchConflictsPhase
       > Running phase: pythonRemoveBinBytecodePhase
       > Running phase: pythonImportsCheckPhase
       > Executing pythonImportsCheckPhase
       > Check whether the following modules can be imported: pywalfox
       > Running phase: pythonMetadataCheckPhase
       > Executing pythonMetadataCheckPhase
       > No package metadata was found for pywalfox-native
       > This usually means that the derivation's pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
       > Use the normalized name for the derivation's pname and its attribute name in python3Packages.
       > See https://packaging.python.org/en/latest/specifications/name-normalization/.
       For full logs, run:
         nix log /nix/store/7xih0x4656sfrnkhhkn3xivih34p2yr9-pywalfox-native-2.9.0.drv
error: Cannot build '/nix/store/rwn0qqm77c93xj6az4wr11mvz9r8jrky-home-manager-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/nqlgrzwm1fkmlvrfxl9zz1cjb67zf67g-home-manager-path
error: Cannot build '/nix/store/wj475xwm8d8imcih1llqhfyrnag5ds5h-home-manager-generation.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ggpbld7284di36q9ms2pbpmj537g8l6z-home-manager-generation

### Steps to reproduce

- use nixos 26.11 with pywalfox
- update to unstable

### Minimal reproducer

```nix

```

### Expected behaviour

it should just work

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.4.0, NixOS, 27.05 (Axolotl), 27.05.20261229.0a961f2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6+1`
 - nixpkgs: `/nix/store/7xckwygydd441bm4sqg2m5s8rxhsj0zy-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/609892
