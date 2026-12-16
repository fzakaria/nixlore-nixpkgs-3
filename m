From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.pytest-check on aarch64-linux
Date: Wed, 16 Dec 2026 08:57:07 +0000
Message-ID: <603112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603112
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

build `python3Packages.pytest-check` on master on `aarch64-linux`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/357134645

### Relevant log output
```console
=================================== FAILURES ===================================
_________________ test_long_locals_follow_verbosity[context-v] _________________
[gw0] linux -- Python 3.14.10 /nix/store/dq4mi544md92pk74hiz99incqpsi53vr-python3-3.14.10/bin/python3.14

pytester = <Pytester PosixPath('/build/pytest-of-nixbld/pytest-0/popen-gw0/test_long_locals_follow_verbosity2')>
verbosity = ['-v'], check_style = 'context'

    @pytest.mark.parametrize("verbosity", [[], ["-v"], ["-vv"]], ids=["default", "v", "vv"])
    @pytest.mark.parametrize("check_style", ["function", "context"])
    def test_long_locals_follow_verbosity(pytester, verbosity, check_style):
        pytester.copy_example("examples/test_example_locals.py")
        test_func = "test_check_func" if check_style == "function" else "test_ctx"
        result = pytester.runpytest(f"test_example_locals.py::{test_func}",
                                    "--showlocals", *verbosity)
        result.assert_outcomes(failed=1)
        output = result.stdout.str()
        assert "big_local" in output
        if verbosity == ["-vv"]:
            assert "99" in output
        else:
>           assert "99" not in output
E           AssertionError: assert '99' not in '===========...============'
E
E             '99' is contained here:
E               d92pk74hiz99incqpsi53vr-python3-3.14.10/bin/python3.14
E             ?           ++
E               cachedir: .pytest_cache
E               rootdir: /build/pytest-of-nixbld/pytest-0/popen-gw0/test_long_locals_follow_verbosity2
E               plugins: check-3.1.0, xdist-3.8.0...
E
E             ...Full output truncated (20 lines hidden), use '-vv' to show

/build/source/tests/test_locals.py:29: AssertionError
----------------------------- Captured stdout call -----------------------------
============================= test session starts ==============================
platform linux -- Python 3.14.10, pytest-9.1.1, pluggy-1.7.0 -- /nix/store/dq4mi544md92pk74hiz99incqpsi53vr-python3-3.14.10/bin/python3.14
cachedir: .pytest_cache
rootdir: /build/pytest-of-nixbld/pytest-0/popen-gw0/test_long_locals_follow_verbosity2
plugins: check-3.1.0, xdist-3.8.0
collecting ... collected 1 item

test_example_locals.py::test_ctx FAILED                                  [100%]

=================================== FAILURES ===================================
___________________________________ test_ctx ___________________________________
FAILURE: assert 1 == 2
test_example_locals.py:10 in test_ctx() -> with check:
a          = 1
big_local  = [0, 1, 2, 3, 4, 5, ...]
b          = 2
test_example_locals.py:12 in test_ctx -> assert a == b
AssertionError: assert 1 == 2


------------------------------------------------------------
Failed Checks: 1
=========================== short test summary info ============================
FAILED test_example_locals.py::test_ctx - FAILURE: assert 1 == 2
============================== 1 failed in 0.14s ===============================
________________ test_long_locals_follow_verbosity[function-v] _________________
[gw2] linux -- Python 3.14.10 /nix/store/dq4mi544md92pk74hiz99incqpsi53vr-python3-3.14.10/bin/python3.14

pytester = <Pytester PosixPath('/build/pytest-of-nixbld/pytest-0/popen-gw2/test_long_locals_follow_verbosity1')>
verbosity = ['-v'], check_style = 'function'

    @pytest.mark.parametrize("verbosity", [[], ["-v"], ["-vv"]], ids=["default", "v", "vv"])
    @pytest.mark.parametrize("check_style", ["function", "context"])
    def test_long_locals_follow_verbosity(pytester, verbosity, check_style):
        pytester.copy_example("examples/test_example_locals.py")
        test_func = "test_check_func" if check_style == "function" else "test_ctx"
        result = pytester.runpytest(f"test_example_locals.py::{test_func}",
                                    "--showlocals", *verbosity)
        result.assert_outcomes(failed=1)
        output = result.stdout.str()
        assert "big_local" in output
        if verbosity == ["-vv"]:
            assert "99" in output
        else:
>           assert "99" not in output
E           AssertionError: assert '99' not in '===========...============'
E
E             '99' is contained here:
E               d92pk74hiz99incqpsi53vr-python3-3.14.10/bin/python3.14
E             ?           ++
E               cachedir: .pytest_cache
E               rootdir: /build/pytest-of-nixbld/pytest-0/popen-gw2/test_long_locals_follow_verbosity1
E               plugins: check-3.1.0, xdist-3.8.0...
E
E             ...Full output truncated (17 lines hidden), use '-vv' to show

/build/source/tests/test_locals.py:29: AssertionError
----------------------------- Captured stdout call -----------------------------
============================= test session starts ==============================
platform linux -- Python 3.14.10, pytest-9.1.1, pluggy-1.7.0 -- /nix/store/dq4mi544md92pk74hiz99incqpsi53vr-python3-3.14.10/bin/python3.14
cachedir: .pytest_cache
rootdir: /build/pytest-of-nixbld/pytest-0/popen-gw2/test_long_locals_follow_verbosity1
plugins: check-3.1.0, xdist-3.8.0
collecting ... collected 1 item

test_example_locals.py::test_check_func FAILED                           [100%]

=================================== FAILURES ===================================
_______________________________ test_check_func ________________________________
FAILURE: check 1 == 2
test_example_locals.py:18 in test_check_func() -> check.equal(a, b)
a          = 1
b          = 2
big_local  = [0, 1, 2, 3, 4, 5, ...]

------------------------------------------------------------
Failed Checks: 1
=========================== short test summary info ============================
FAILED test_example_locals.py::test_check_func - FAILURE: check 1 == 2
============================== 1 failed in 0.66s ===============================
=========================== short test summary info ============================
SKIPPED [1] tests/test_parallel_threads.py:4: requires pytest-run-parallel
SKIPPED [1] tests/test_reportlog.py:4: requires pytest-reportlog
SKIPPED [1] tests/test_thread_runner_compat.py:29: requires pytest-freethreaded
SKIPPED [1] tests/test_thread_runner_compat.py:4: requires pytest-swarm
FAILED tests/test_locals.py::test_long_locals_follow_verbosity[context-v] - AssertionError: assert '99' not in '===========...============'
FAILED tests/test_locals.py::test_long_locals_follow_verbosity[function-v] - AssertionError: assert '99' not in '===========...============'
================== 2 failed, 127 passed, 4 skipped in 40.53s ===================
```
### Additional context

Same version built fine 3 weeks ago: https://hydra.nixos.org/build/355657523

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.18.65, NixOS, 27.05 (Axolotl), 27.05.20261208.87d6dca`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/nix/store/hwjd38gl5c5ai5j04jjll9y1rhxgyca8-source`

### Notify maintainers

@sarahec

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
GitHub: https://github.com/NixOS/nixpkgs/issues/603112
