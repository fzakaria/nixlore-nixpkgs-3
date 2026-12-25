From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.forecast-solar: pin to pytest 9.1
Date: Fri, 25 Dec 2026 19:17:01 +0000
Message-ID: <607345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607345
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

similar to https://github.com/NixOS/nixpkgs/pull/606846

package doesn't build on `nixos-unstable` (or `master` for that matter) due to failures in `pytestCheckPhase`, pinning pytest to 9.1 fixes it

seems related to / caused by https://github.com/pytest-dev/pytest/pull/14984/

build log on current `master`
```
building '/nix/store/2ricz9rdmg2ifq9f2vr0chyyf1mqahm4-python3.14-forecast-solar-6.0.0.drv'...
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-metadata-check-hook.sh
Using pythonMetadataCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pyproject-version-patch-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
unpacking source archive /nix/store/j0l50v7b9y041kyylsf4kxp24fmp5fq3-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/uv.lock"
Running phase: patchPhase
Executing pyprojectVersionPatchPhase
Changing version in pyproject.toml from '0.0.0' to '6.0.0'.
Finished executing pyprojectVersionPatchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built forecast_solar-6.0.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for forecast_solar-6.0.0-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
Executing pypaInstallPhase
Successfully installed forecast_solar-6.0.0-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/zkbn6irrldl5g1s9v4rp1c9yx3332qv1-python3.14-forecast-solar-6.0.0-dist
checking for references to /build/ in /nix/store/zkbn6irrldl5g1s9v4rp1c9yx3332qv1-python3.14-forecast-solar-6.0.0-dist...
patching script interpreter paths in /nix/store/zkbn6irrldl5g1s9v4rp1c9yx3332qv1-python3.14-forecast-solar-6.0.0-dist
shrinking RPATHs of ELF executables and libraries in /nix/store/5i99qi77nvz8f00zq34vhwv6lf1c4gch-python3.14-forecast-solar-6.0.0
checking for references to /build/ in /nix/store/5i99qi77nvz8f00zq34vhwv6lf1c4gch-python3.14-forecast-solar-6.0.0...
patching script interpreter paths in /nix/store/5i99qi77nvz8f00zq34vhwv6lf1c4gch-python3.14-forecast-solar-6.0.0
stripping (with command strip and flags -S -p) in /nix/store/5i99qi77nvz8f00zq34vhwv6lf1c4gch-python3.14-forecast-solar-6.0.0/lib
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: forecast_solar
Running phase: pythonMetadataCheckPhase
Executing pythonMetadataCheckPhase
Running phase: pytestCheckPhase
Executing pytestCheckPhase
pytest flags: -m pytest -k not\ \(test_api_key_validation\)\ and\ not\ \(test_estimated_forecast\)\ and\ not\ \(test_internal_session\)\ and\ not\ \(test_json_request\)\ and\ not\ \(test_plane_validation\)\ and\ not\ \(test_status_400\)\ and\ not\ \(test_status_401\)\ and\ not\ \(test_status_422\)\ and\ not\ \(test_status_429\)
/nix/store/hcyxcm02r5niqbx012fslk9ndcyns4r6-python3.14-pytest-asyncio-0.26.0/lib/python3.14/site-packages/pytest_asyncio/plugin.py:217: PytestDeprecationWarning: The configuration option "asyncio_default_fixture_loop_scope" is unset.
The event loop scope for asynchronous fixtures will default to the fixture caching scope. Future versions of pytest-asyncio will default the loop scope for asynchronous fixtures to function scope. Set the default fixture loop scope explicitly in order to avoid unexpected behavior in the future. Valid fixture loop scopes are: "function", "class", "module", "package", "session"

  warnings.warn(PytestDeprecationWarning(_DEFAULT_FIXTURE_LOOP_SCOPE_UNSET))
============================= test session starts ==============================
platform linux -- Python 3.14.11, pytest-9.2.0, pluggy-1.7.0
rootdir: /build/source
configfile: pyproject.toml
plugins: aresponses-3.0.0, asyncio-0.26.0, cov-stub-1.0.0, pytest_freezer-0.4.9, syrupy-7.0.4
asyncio: mode=Mode.AUTO, asyncio_default_fixture_loop_scope=None, asyncio_default_test_loop_scope=function
collected 0 items / 3 errors

==================================== ERRORS ====================================
__________________ ERROR collecting tests/test_exceptions.py ___________________
/nix/store/hcyxcm02r5niqbx012fslk9ndcyns4r6-python3.14-pytest-asyncio-0.26.0/lib/python3.14/site-packages/pytest_asyncio/plugin.py:762: in _patched_collect
    return collector.__original_collect()
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/python.py:587: in collect
    return super().collect()
           ^^^^^^^^^^^^^^^^^
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/python.py:453: in collect
    res = ihook.pytest_pycollect_makeitem(
/nix/store/nphqahjndjjkf246j94lxqbh32aydz5l-python3.14-pluggy-1.7.0/lib/python3.14/site-packages/pluggy/_caller.py:197: in __call__
    return self._hookexec(
/nix/store/nphqahjndjjkf246j94lxqbh32aydz5l-python3.14-pluggy-1.7.0/lib/python3.14/site-packages/pluggy/_manager.py:183: in _hookexec
    return self._inner_hookexec(hook_name, methods, kwargs, firstresult)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/nphqahjndjjkf246j94lxqbh32aydz5l-python3.14-pluggy-1.7.0/lib/python3.14/site-packages/pluggy/_execution.py:64: in run_old_style_hookwrapper
    return result.get_result()
           ^^^^^^^^^^^^^^^^^^^
/nix/store/hcyxcm02r5niqbx012fslk9ndcyns4r6-python3.14-pytest-asyncio-0.26.0/lib/python3.14/site-packages/pytest_asyncio/plugin.py:647: in pytest_pycollect_makeitem_convert_async_functions_to_subclass
    ) = hook_result.get_result()
        ^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/nphqahjndjjkf246j94lxqbh32aydz5l-python3.14-pluggy-1.7.0/lib/python3.14/site-packages/pluggy/_execution.py:49: in run_old_style_hookwrapper
    res = yield
          ^^^^^
/nix/store/hcyxcm02r5niqbx012fslk9ndcyns4r6-python3.14-pytest-asyncio-0.26.0/lib/python3.14/site-packages/pytest_asyncio/plugin.py:629: in pytest_pycollect_makeitem_preprocess_async_fixtures
    _preprocess_async_fixtures(collector, _HOLDER)
/nix/store/hcyxcm02r5niqbx012fslk9ndcyns4r6-python3.14-pytest-asyncio-0.26.0/lib/python3.14/site-packages/pytest_asyncio/plugin.py:251: in _preprocess_async_fixtures
    for fixtures in fixturemanager._arg2fixturedefs.values():
                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E   AttributeError: 'FixtureManager' object has no attribute '_arg2fixturedefs'. Did you mean: '_arg2node2fixturedefs'?
___________________ ERROR collecting tests/test_forecast.py ____________________
/nix/store/hcyxcm02r5niqbx012fslk9ndcyns4r6-python3.14-pytest-asyncio-0.26.0/lib/python3.14/site-packages/pytest_asyncio/plugin.py:762: in _patched_collect
    return collector.__original_collect()
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/python.py:587: in collect
    return super().collect()
           ^^^^^^^^^^^^^^^^^
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/python.py:453: in collect
    res = ihook.pytest_pycollect_makeitem(
/nix/store/nphqahjndjjkf246j94lxqbh32aydz5l-python3.14-pluggy-1.7.0/lib/python3.14/site-packages/pluggy/_caller.py:197: in __call__
    return self._hookexec(
/nix/store/nphqahjndjjkf246j94lxqbh32aydz5l-python3.14-pluggy-1.7.0/lib/python3.14/site-packages/pluggy/_manager.py:183: in _hookexec
    return self._inner_hookexec(hook_name, methods, kwargs, firstresult)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/nphqahjndjjkf246j94lxqbh32aydz5l-python3.14-pluggy-1.7.0/lib/python3.14/site-packages/pluggy/_execution.py:64: in run_old_style_hookwrapper
    return result.get_result()
           ^^^^^^^^^^^^^^^^^^^
/nix/store/hcyxcm02r5niqbx012fslk9ndcyns4r6-python3.14-pytest-asyncio-0.26.0/lib/python3.14/site-packages/pytest_asyncio/plugin.py:647: in pytest_pycollect_makeitem_convert_async_functions_to_subclass
    ) = hook_result.get_result()
        ^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/nphqahjndjjkf246j94lxqbh32aydz5l-python3.14-pluggy-1.7.0/lib/python3.14/site-packages/pluggy/_execution.py:49: in run_old_style_hookwrapper
    res = yield
          ^^^^^
/nix/store/hcyxcm02r5niqbx012fslk9ndcyns4r6-python3.14-pytest-asyncio-0.26.0/lib/python3.14/site-packages/pytest_asyncio/plugin.py:629: in pytest_pycollect_makeitem_preprocess_async_fixtures
    _preprocess_async_fixtures(collector, _HOLDER)
/nix/store/hcyxcm02r5niqbx012fslk9ndcyns4r6-python3.14-pytest-asyncio-0.26.0/lib/python3.14/site-packages/pytest_asyncio/plugin.py:251: in _preprocess_async_fixtures
    for fixtures in fixturemanager._arg2fixturedefs.values():
                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E   AttributeError: 'FixtureManager' object has no attribute '_arg2fixturedefs'. Did you mean: '_arg2node2fixturedefs'?
____________________ ERROR collecting tests/test_models.py _____________________
/nix/store/hcyxcm02r5niqbx012fslk9ndcyns4r6-python3.14-pytest-asyncio-0.26.0/lib/python3.14/site-packages/pytest_asyncio/plugin.py:762: in _patched_collect
    return collector.__original_collect()
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/python.py:587: in collect
    return super().collect()
           ^^^^^^^^^^^^^^^^^
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/python.py:453: in collect
    res = ihook.pytest_pycollect_makeitem(
/nix/store/nphqahjndjjkf246j94lxqbh32aydz5l-python3.14-pluggy-1.7.0/lib/python3.14/site-packages/pluggy/_caller.py:197: in __call__
    return self._hookexec(
/nix/store/nphqahjndjjkf246j94lxqbh32aydz5l-python3.14-pluggy-1.7.0/lib/python3.14/site-packages/pluggy/_manager.py:183: in _hookexec
    return self._inner_hookexec(hook_name, methods, kwargs, firstresult)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/nphqahjndjjkf246j94lxqbh32aydz5l-python3.14-pluggy-1.7.0/lib/python3.14/site-packages/pluggy/_execution.py:64: in run_old_style_hookwrapper
    return result.get_result()
           ^^^^^^^^^^^^^^^^^^^
/nix/store/hcyxcm02r5niqbx012fslk9ndcyns4r6-python3.14-pytest-asyncio-0.26.0/lib/python3.14/site-packages/pytest_asyncio/plugin.py:647: in pytest_pycollect_makeitem_convert_async_functions_to_subclass
    ) = hook_result.get_result()
        ^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/nphqahjndjjkf246j94lxqbh32aydz5l-python3.14-pluggy-1.7.0/lib/python3.14/site-packages/pluggy/_execution.py:49: in run_old_style_hookwrapper
    res = yield
          ^^^^^
/nix/store/hcyxcm02r5niqbx012fslk9ndcyns4r6-python3.14-pytest-asyncio-0.26.0/lib/python3.14/site-packages/pytest_asyncio/plugin.py:629: in pytest_pycollect_makeitem_preprocess_async_fixtures
    _preprocess_async_fixtures(collector, _HOLDER)
/nix/store/hcyxcm02r5niqbx012fslk9ndcyns4r6-python3.14-pytest-asyncio-0.26.0/lib/python3.14/site-packages/pytest_asyncio/plugin.py:251: in _preprocess_async_fixtures
    for fixtures in fixturemanager._arg2fixturedefs.values():
                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E   AttributeError: 'FixtureManager' object has no attribute '_arg2fixturedefs'. Did you mean: '_arg2node2fixturedefs'?
=============================== warnings summary ===============================
../../nix/store/hcyxcm02r5niqbx012fslk9ndcyns4r6-python3.14-pytest-asyncio-0.26.0/lib/python3.14/site-packages/pytest_asyncio/plugin.py:14
../../nix/store/hcyxcm02r5niqbx012fslk9ndcyns4r6-python3.14-pytest-asyncio-0.26.0/lib/python3.14/site-packages/pytest_asyncio/plugin.py:14
  /nix/store/hcyxcm02r5niqbx012fslk9ndcyns4r6-python3.14-pytest-asyncio-0.26.0/lib/python3.14/site-packages/pytest_asyncio/plugin.py:14: DeprecationWarning: 'asyncio.AbstractEventLoopPolicy' is deprecated and slated for removal in Python 3.16
    from asyncio import AbstractEventLoop, AbstractEventLoopPolicy

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_exceptions.py - AttributeError: 'FixtureManager' object has no attribute '_arg2fixturedefs'...
ERROR tests/test_forecast.py - AttributeError: 'FixtureManager' object has no attribute '_arg2fixturedefs'...
ERROR tests/test_models.py - AttributeError: 'FixtureManager' object has no attribute '_arg2fixturedefs'...
!!!!!!!!!!!!!!!!!!! Interrupted: 3 errors during collection !!!!!!!!!!!!!!!!!!!!
======================== 2 warnings, 3 errors in 0.28s =========================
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
GitHub: https://github.com/NixOS/nixpkgs/pull/607345
base-commit: 0d29900d8b3db967dd54b1b7f41bdf26b812030c
