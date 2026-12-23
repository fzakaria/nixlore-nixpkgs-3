From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python314Packages.nox
Date: Wed, 23 Dec 2026 18:19:06 +0000
Message-ID: <606570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606570
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

On `staging-next`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/357967141

### Relevant log output
```console
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

string_spec = '<3.14,<3.12.'

    def _parse_specifier(string_spec: str) -> PythonSpec | None:
        if not (match := SPECIFIER_PATTERN.match(string_spec.strip())):
            return None
        spec_text = match["spec"].strip()
        version_specifier = SpecifierSet.from_string(spec_text)
        # the set never raises: it keeps an unparsable version as None and drops items without an operator
        items = [item for item in spec_text.split(",") if item.strip()]
        if len(items) != len(version_specifier.specifiers) or any(spec.version is None for spec in version_specifier):
            msg = f"invalid version specifier {string_spec!r}"
>           raise ValueError(msg)
E           ValueError: invalid version specifier '<3.14,<3.12.'

/nix/store/g02bm2s68rmcp21xmjdia1i2pnpbq650-python3.14-python-discovery-1.9.0/lib/python3.14/site-packages/python_discovery/_py_spec.py:120: ValueError
=================================== XPASSES ====================================
________________________ test_no_color_timestamp[color] ________________________
----------------------------- Captured stderr call -----------------------------
nox > [2026-12-23 18:01:56,745] bar
nox > [2026-12-23 18:01:56,745] bar
foo
------------------------------ Captured log call -------------------------------
INFO     nox:test_logger.py:75 bar
INFO     nox:test_logger.py:84 bar
=========================== short test summary info ============================
SKIPPED [1] tests/test_rattler.py:34: could not import 'rattler': No module named 'rattler'
SKIPPED [14] tests/test_command.py:119: Only run this test on Windows.
SKIPPED [1] tests/test_command.py:143: Only run this test on Windows.
SKIPPED [1] tests/test_command.py:160: Only run this test on Windows.
SKIPPED [1] tests/test_command.py:171: Only run this test on Windows.
SKIPPED [1] tests/test_command.py:200: Needs git
SKIPPED [1] tests/test_command.py:560: Only run this test on Windows.
SKIPPED [1] tests/test_command.py:585: Only run this test on Windows.
SKIPPED [2] tests/test_main.py:590: Python 3.10 and 3.11 required
SKIPPED [1] tests/test_sessions.py:1283: Missing conda command.
SKIPPED [1] tests/test_virtualenv.py:304: Missing conda command.
SKIPPED [1] tests/test_virtualenv.py:313: Missing conda command.
SKIPPED [1] tests/test_virtualenv.py:322: Missing conda command.
SKIPPED [1] tests/test_virtualenv.py:350: Missing conda command.
SKIPPED [1] tests/test_virtualenv.py:363: Missing conda command.
SKIPPED [1] tests/test_virtualenv.py:378: Missing conda command.
SKIPPED [4] tests/test_virtualenv.py:396: Missing conda command.
SKIPPED [1] tests/test_virtualenv.py:419: Missing conda command.
SKIPPED [1] tests/test_virtualenv.py:432: Missing conda command.
SKIPPED [1] tests/test_virtualenv.py:437: Missing conda command.
SKIPPED [1] tests/test_virtualenv.py:802: Missing conda command.
SKIPPED [1] tests/test_virtualenv.py:817: Missing conda command.
SKIPPED [1] tests/test_virtualenv.py:833: Missing conda command.
SKIPPED [4] tests/test_virtualenv.py:854: Missing conda command.
SKIPPED [1] tests/test_virtualenv.py:882: Missing conda command.
SKIPPED [1] tests/test_virtualenv.py:1496: Python 2.7 unsupported for virtualenv>=20.22.0
SKIPPED [1] tests/test_virtualenv.py:1974: could not import 'pbs_installer': No module named 'pbs_installer'
SKIPPED [1] tests/test_virtualenv.py:2019: could not import 'pbs_installer': No module named 'pbs_installer'
XPASS tests/test_logger.py::test_no_color_timestamp[color]
FAILED tests/test_virtualenv.py::test_concrete_install_target[>=3.13t-3.13t] - AssertionError: assert '3.13' == '3.13t'
FAILED tests/test_virtualenv.py::test_concrete_install_target[<3.14t,!=3.13.*-3.12t] - ValueError: invalid version specifier '<3.14t,!=3.13.*'
FAILED tests/test_virtualenv.py::test_concrete_install_target[<3.13,<3.14t-3.12t] - AssertionError: assert '3.12' == '3.12t'
FAILED tests/test_virtualenv.py::test_concrete_install_target[<3.12.-None] - ValueError: invalid version specifier '<3.12.'
FAILED tests/test_virtualenv.py::test_concrete_install_target[<3.14,<3.12.-None] - ValueError: invalid version specifier '<3.14,<3.12.'
===== 5 failed, 923 passed, 48 skipped, 19 deselected, 1 xpassed in 23.11s =====
```
### Additional context

_No response_

### System metadata

Not platform dependent

### Notify maintainers

@doronbehar @fabaff

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606570
