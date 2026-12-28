From: "berquist" <berquist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.pytest-ty: init at 0.4.0
Date: Mon, 28 Dec 2026 16:51:11 +0000
Message-ID: <608575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608575
X-GitHub-Login: berquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is similar to `pytest-ruff` in that it runs the type checker on each file as a pytest test when adding a pytest flag, in this case `--ty`.

- PyPI: https://pypi.org/project/pytest-ty/
- GitHub: https://github.com/boidolr/pytest-ty

Test output:
```console
python3.14-pytest-ty> pytest flags: -m pytest
python3.14-pytest-ty> ============================= test session starts ==============================
python3.14-pytest-ty> platform linux -- Python 3.14.11, pytest-9.2.0, pluggy-1.7.0
python3.14-pytest-ty> rootdir: /build/source
python3.14-pytest-ty> configfile: pyproject.toml
python3.14-pytest-ty> plugins: ty-0.4.0, cov-7.1.0
python3.14-pytest-ty> collected 17 items
python3.14-pytest-ty> tests/test_pytest_ty.py .................                                [100%]
python3.14-pytest-ty> ================================ tests coverage ================================
python3.14-pytest-ty> _______________ coverage: platform linux, python 3.14.11-final-0 _______________
python3.14-pytest-ty> Name                                                                                                                        Stmts   Miss  Cover
python3.14-pytest-ty> -----------------------------------------------------------------------------------------------------------------------------------------------
python3.14-pytest-ty> /nix/store/55rlvqfnhjlhsw70y7wnrracjg3ifxh0-python3.14-pytest-ty-0.4.0/lib/python3.14/site-packages/pytest_ty/__init__.py       0      0   100%
python3.14-pytest-ty> /nix/store/55rlvqfnhjlhsw70y7wnrracjg3ifxh0-python3.14-pytest-ty-0.4.0/lib/python3.14/site-packages/pytest_ty/plugin.py        97     35    64%
python3.14-pytest-ty> -----------------------------------------------------------------------------------------------------------------------------------------------
python3.14-pytest-ty> TOTAL                                                                                                                          97     35    64%
python3.14-pytest-ty> ============================== 17 passed in 3.02s ==============================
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
GitHub: https://github.com/NixOS/nixpkgs/pull/608575
base-commit: 84e5a0c65cf392aa4bcd5e20f2880dbadee9a14c
