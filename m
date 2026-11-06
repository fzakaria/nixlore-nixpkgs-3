From: "Lillecarl" <Lillecarl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.nanobind{,_3}: fix build on free-threaded Python
Date: Fri, 06 Nov 2026 12:08:48 +0000
Message-ID: <583989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583989
X-GitHub-Login: Lillecarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261106120848.-tcQsk93Tad_gGoDMW3Rwc4TP50M9El0LuyQxE37aVU@z>

Builds on #583986 (merged), which adds `isFreeThreaded`.

`python314FreeThreading.pkgs.nanobind` and `nanobind_3` fail to configure:

```
Could NOT find Python (missing: Python_EXECUTABLE Python_INCLUDE_DIRS Interpreter Development.Module)
    Reason given by package:
        Interpreter: Wrong ABI for the interpreter "/nix/store/…-python3-3.14.8/bin/python"
```

The cmake hook configures nanobind as the top-level project, so `NB_TEST` is on and `find_package(Python)` runs (the test build in `preCheck` uses this configure). CMake's FindPython defaults the `gil_disabled` field of `Python_FIND_ABI` to `OFF` and refuses a free-threaded interpreter. This PR passes `-DPython_FIND_ABI=ANY;ANY;ANY;ON` when the package-set argument `isFreeThreaded` is true. The flag is absent otherwise. The GIL derivations of both packages are unchanged on python313 and python314, so nothing rebuilds.

To test: a plain `nix build -f . python314FreeThreading.pkgs.nanobind` on master fails earlier, on unrelated dependency tests (defusedxml, meson-python, execnet, …). I built with every package's tests turned off:

```nix
let
  pkgs = import ./. { };
  python = pkgs.python314FreeThreading.override {
    self = python;
    packageOverrides = _: super: pkgs.lib.mapAttrs (_: p:
      if pkgs.lib.isDerivation p && p ? overridePythonAttrs then p.overridePythonAttrs { doCheck = false; } else p) super;
  };
in { inherit (python.pkgs) nanobind nanobind_3; }
```

Out of scope: a consumer that calls FindPython in its own CMake can hit the same error on free-threaded Python.

`nixpkgs-review rev` on x86_64-linux, over this PR with #583986: 1 package built, `nixpkgs-manual`. It does not evaluate the free-threaded package sets, so the nanobind builds above are the test of the fix.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

---

Written with Claude Code (Claude Opus 5.5): the diagnosis, the patch and this description. The commits carry `Assisted-by:` trailers.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/583989
base-commit: 4808036785c0fbdd178f11a6c381a90ec2bdda18
