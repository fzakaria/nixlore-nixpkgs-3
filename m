From: "fifal" <fifal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ranger: change pname to ranger-fm to fix build
Date: Fri, 25 Dec 2026 09:57:26 +0000
Message-ID: <607165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607165
X-GitHub-Login: fifal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225095726.ggR8SzVmkM0TIhePkjSE6fjSQFeMuuUsNRYDWICoWCI@z>

This commit changes the ranger pname to `ranger-fm` to correspond to project name in ranger [setup.py](https://github.com/ranger/ranger/blob/master/setup.py#L60) which fixes this build error:
```
error: Cannot build '/nix/store/fs7bp4szm5sgfkdv60a2fx3jh862wdjp-ranger-1.9.4-unstable-2026-11-26.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/6ac85bi1pcgmr44vcd3pn43cy18889yz-ranger-1.9.4-unstable-2026-11-26
         /nix/store/zwx9gmhyilzs620n90rxwv19as3wyzbd-ranger-1.9.4-unstable-2026-11-26-dist
       Last 25 log lines:
       > gzipping man pages under /nix/store/6ac85bi1pcgmr44vcd3pn43cy18889yz-ranger-1.9.4-unstable-2026-11-26/share
/man/
       > patching script interpreter paths in /nix/store/6ac85bi1pcgmr44vcd3pn43cy18889yz-ranger-1.9.4-unstable-2026
-11-26
       > /nix/store/6ac85bi1pcgmr44vcd3pn43cy18889yz-ranger-1.9.4-unstable-2026-11-26/share/doc/ranger/tools/convert
_papermode_to_metadata.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/m25558qh08q0f75
xw8nkmffjhnrm55n6-python3-3.14.11/bin/python"
       > /nix/store/6ac85bi1pcgmr44vcd3pn43cy18889yz-ranger-1.9.4-unstable-2026-11-26/share/doc/ranger/tools/perform
ance_test.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/m25558qh08q0f75xw8nkmffjhnrm
55n6-python3-3.14.11/bin/python"
       > /nix/store/6ac85bi1pcgmr44vcd3pn43cy18889yz-ranger-1.9.4-unstable-2026-11-26/share/doc/ranger/tools/print_k
eys.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-p
ython3-3.14.11/bin/python"
       > /nix/store/6ac85bi1pcgmr44vcd3pn43cy18889yz-ranger-1.9.4-unstable-2026-11-26/share/doc/ranger/tools/print_c
olors.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6
-python3-3.14.11/bin/python"
       > stripping (with command strip and flags -S -p) in /nix/store/6ac85bi1pcgmr44vcd3pn43cy18889yz-ranger-1.9.4-
unstable-2026-11-26/lib /nix/store/6ac85bi1pcgmr44vcd3pn43cy18889yz-ranger-1.9.4-unstable-2026-11-26/bin
       > Rewriting #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14 to #!/nix/store/m255
58qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11
       > wrapping `/nix/store/6ac85bi1pcgmr44vcd3pn43cy18889yz-ranger-1.9.4-unstable-2026-11-26/bin/ranger'...
       > Rewriting #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14 to #!/nix/store/m255
58qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11
       > wrapping `/nix/store/6ac85bi1pcgmr44vcd3pn43cy18889yz-ranger-1.9.4-unstable-2026-11-26/bin/rifle'...
       > Executing pythonRemoveTestsDir
       > Finished executing pythonRemoveTestsDir
       > Running phase: installCheckPhase
       > no Makefile or custom installCheckPhase, doing nothing
       > Running phase: pythonCatchConflictsPhase
       > Running phase: pythonRemoveBinBytecodePhase
       > Running phase: pythonImportsCheckPhase
       > Executing pythonImportsCheckPhase
       > Running phase: pythonMetadataCheckPhase
       > Executing pythonMetadataCheckPhase
       > No package metadata was found for ranger
       > This usually means that the derivation's pname does not correspond to the project name, as found on PyPI, i
n pyproject.toml, or in setup.{py,cfg}.
       > Use the normalized name for the derivation's pname and its attribute name in python3Packages.
       > See https://packaging.python.org/en/latest/specifications/name-normalization/.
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
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/607165
base-commit: fd174b72b83995b48278c012946dc9cf85ff2211
