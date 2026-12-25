From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ha-mcp
Date: Fri, 25 Dec 2026 23:33:33 +0000
Message-ID: <607439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607439
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce
```
nix-build  . -A ha-mcp
```
on a local nixpkgs clone

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/358565192

### Relevant log output
```console
==================================== ERRORS ====================================
_ ERROR at teardown of TestHelpersList.test_listing_reports_stored_config_not_runtime_state _
[gw5] linux -- Python 3.14.11 /nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/runner.py:361: in from_call
    result: TResult | None = func()
                             ^^^^^^
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/runner.py:250: in <lambda>
    lambda: runtest_hook(item=item, **kwds),
            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/nphqahjndjjkf246j94lxqbh32aydz5l-python3.14-pluggy-1.7.0/lib/python3.14/site-packages/pluggy/_caller.py:197: in __call__
    return self._hookexec(
/nix/store/nphqahjndjjkf246j94lxqbh32aydz5l-python3.14-pluggy-1.7.0/lib/python3.14/site-packages/pluggy/_manager.py:183: in _hookexec
    return self._inner_hookexec(hook_name, methods, kwargs, firstresult)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/logging.py:886: in pytest_runtest_teardown
    yield
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/capture.py:911: in pytest_runtest_teardown
    return (yield)
            ^^^^^
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/runner.py:199: in pytest_runtest_teardown
    item.session._setupstate.teardown_exact(nextitem)
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/runner.py:579: in teardown_exact
    raise exceptions[0]
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/runner.py:568: in teardown_exact
    fin()
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/fixtures.py:1235: in finish
    raise exceptions[0]
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/fixtures.py:1225: in finish
    fin()
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/fixtures.py:1083: in _teardown_yield_fixture
    next(it)
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/monkeypatch.py:62: in monkeypatch
    mpatch.undo()
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/monkeypatch.py:437: in undo
    delattr(obj, name)
E   AttributeError: '_CommandSurface' object has no attribute '_resolve_registries'
_ ERROR at teardown of TestEntityJoins.test_domain_filter_applies_to_entities __
[gw6] linux -- Python 3.14.11 /nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/runner.py:361: in from_call
    result: TResult | None = func()
                             ^^^^^^
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/runner.py:250: in <lambda>
    lambda: runtest_hook(item=item, **kwds),
            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/nphqahjndjjkf246j94lxqbh32aydz5l-python3.14-pluggy-1.7.0/lib/python3.14/site-packages/pluggy/_caller.py:197: in __call__
    return self._hookexec(
/nix/store/nphqahjndjjkf246j94lxqbh32aydz5l-python3.14-pluggy-1.7.0/lib/python3.14/site-packages/pluggy/_manager.py:183: in _hookexec
    return self._inner_hookexec(hook_name, methods, kwargs, firstresult)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/logging.py:886: in pytest_runtest_teardown
    yield
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/capture.py:911: in pytest_runtest_teardown
    return (yield)
            ^^^^^
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/runner.py:199: in pytest_runtest_teardown
    item.session._setupstate.teardown_exact(nextitem)
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/runner.py:579: in teardown_exact
    raise exceptions[0]
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/runner.py:568: in teardown_exact
    fin()
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/fixtures.py:1235: in finish
    raise exceptions[0]
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/fixtures.py:1225: in finish
    fin()
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/fixtures.py:1083: in _teardown_yield_fixture
    next(it)
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/monkeypatch.py:62: in monkeypatch
    mpatch.undo()
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/monkeypatch.py:437: in undo
    delattr(obj, name)
E   AttributeError: '_CommandSurface' object has no attribute '_resolve_registries'
____________ ERROR at teardown of TestEntityJoins.test_state_filter ____________
[gw6] linux -- Python 3.14.11 /nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/runner.py:361: in from_call
    result: TResult | None = func()
                             ^^^^^^
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/runner.py:250: in <lambda>
    lambda: runtest_hook(item=item, **kwds),
            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/nphqahjndjjkf246j94lxqbh32aydz5l-python3.14-pluggy-1.7.0/lib/python3.14/site-packages/pluggy/_caller.py:197: in __call__
    return self._hookexec(
/nix/store/nphqahjndjjkf246j94lxqbh32aydz5l-python3.14-pluggy-1.7.0/lib/python3.14/site-packages/pluggy/_manager.py:183: in _hookexec
    return self._inner_hookexec(hook_name, methods, kwargs, firstresult)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/logging.py:886: in pytest_runtest_teardown
    yield
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/capture.py:911: in pytest_runtest_teardown
    return (yield)
            ^^^^^
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/runner.py:199: in pytest_runtest_teardown
    item.session._setupstate.teardown_exact(nextitem)
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/runner.py:579: in teardown_exact
    raise exceptions[0]
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/runner.py:568: in teardown_exact
    fin()
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/fixtures.py:1235: in finish
    raise exceptions[0]
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/fixtures.py:1225: in finish
    fin()
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/fixtures.py:1083: in _teardown_yield_fixture
    next(it)
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/monkeypatch.py:62: in monkeypatch
    mpatch.undo()
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/monkeypatch.py:437: in undo
    delattr(obj, name)
E   AttributeError: '_CommandSurface' object has no attribute '_resolve_registries'
_ ERROR at teardown of TestHelpersList.test_rename_shows_current_values_issue_1794 _
[gw5] linux -- Python 3.14.11 /nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/runner.py:361: in from_call
    result: TResult | None = func()
                             ^^^^^^
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/runner.py:250: in <lambda>
    lambda: runtest_hook(item=item, **kwds),
            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/nphqahjndjjkf246j94lxqbh32aydz5l-python3.14-pluggy-1.7.0/lib/python3.14/site-packages/pluggy/_caller.py:197: in __call__
    return self._hookexec(
/nix/store/nphqahjndjjkf246j94lxqbh32aydz5l-python3.14-pluggy-1.7.0/lib/python3.14/site-packages/pluggy/_manager.py:183: in _hookexec
    return self._inner_hookexec(hook_name, methods, kwargs, firstresult)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/logging.py:886: in pytest_runtest_teardown
    yield
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/capture.py:911: in pytest_runtest_teardown
    return (yield)
            ^^^^^
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/runner.py:199: in pytest_runtest_teardown
    item.session._setupstate.teardown_exact(nextitem)
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/runner.py:579: in teardown_exact
    raise exceptions[0]
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/runner.py:568: in teardown_exact
    fin()
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/fixtures.py:1235: in finish
    raise exceptions[0]
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/fixtures.py:1225: in finish
    fin()
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/fixtures.py:1083: in _teardown_yield_fixture
    next(it)
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/monkeypatch.py:62: in monkeypatch
    mpatch.undo()
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/monkeypatch.py:437: in undo
    delattr(obj, name)
E   AttributeError: '_CommandSurface' object has no attribute '_resolve_registries'
_____ ERROR at teardown of TestEntityJoins.test_area_filter_by_name_or_id ______
[gw6] linux -- Python 3.14.11 /nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/runner.py:361: in from_call
    result: TResult | None = func()
                             ^^^^^^
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/runner.py:250: in <lambda>
    lambda: runtest_hook(item=item, **kwds),
            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/nphqahjndjjkf246j94lxqbh32aydz5l-python3.14-pluggy-1.7.0/lib/python3.14/site-packages/pluggy/_caller.py:197: in __call__
    return self._hookexec(
/nix/store/nphqahjndjjkf246j94lxqbh32aydz5l-python3.14-pluggy-1.7.0/lib/python3.14/site-packages/pluggy/_manager.py:183: in _hookexec
    return self._inner_hookexec(hook_name, methods, kwargs, firstresult)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/logging.py:886: in pytest_runtest_teardown
    yield
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/capture.py:911: in pytest_runtest_teardown
    return (yield)
            ^^^^^
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/runner.py:199: in pytest_runtest_teardown
    item.session._setupstate.teardown_exact(nextitem)
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/runner.py:579: in teardown_exact
    raise exceptions[0]
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/runner.py:568: in teardown_exact
    fin()
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/fixtures.py:1235: in finish
    raise exceptions[0]
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/fixtures.py:1225: in finish
    fin()
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/fixtures.py:1083: in _teardown_yield_fixture
    next(it)
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/monkeypatch.py:62: in monkeypatch
    mpatch.undo()
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/monkeypatch.py:437: in undo
    delattr(obj, name)
E   AttributeError: '_CommandSurface' object has no attribute '_resolve_registries'
_ ERROR at teardown of TestHelpersList.test_helper_without_state_is_still_listed _
[gw5] linux -- Python 3.14.11 /nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/runner.py:361: in from_call
    result: TResult | None = func()
                             ^^^^^^
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/runner.py:250: in <lambda>
    lambda: runtest_hook(item=item, **kwds),
            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/nphqahjndjjkf246j94lxqbh32aydz5l-python3.14-pluggy-1.7.0/lib/python3.14/site-packages/pluggy/_caller.py:197: in __call__
    return self._hookexec(
/nix/store/nphqahjndjjkf246j94lxqbh32aydz5l-python3.14-pluggy-1.7.0/lib/python3.14/site-packages/pluggy/_manager.py:183: in _hookexec
    return self._inner_hookexec(hook_name, methods, kwargs, firstresult)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/logging.py:886: in pytest_runtest_teardown
    yield
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/capture.py:911: in pytest_runtest_teardown
    return (yield)
            ^^^^^
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/runner.py:199: in pytest_runtest_teardown
    item.session._setupstate.teardown_exact(nextitem)
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/runner.py:579: in teardown_exact
    raise exceptions[0]
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/runner.py:568: in teardown_exact
    fin()
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/fixtures.py:1235: in finish
    raise exceptions[0]
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/fixtures.py:1225: in finish
    fin()
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/fixtures.py:1083: in _teardown_yield_fixture
    next(it)
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/monkeypatch.py:62: in monkeypatch
    mpatch.undo()
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/monkeypatch.py:437: in undo
    delattr(obj, name)
E   AttributeError: '_CommandSurface' object has no attribute '_resolve_registries'
_ ERROR at teardown of TestCrossSeam.test_server_sends_the_command_the_component_registers _
[gw4] linux -- Python 3.14.11 /nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/runner.py:361: in from_call
    result: TResult | None = func()
                             ^^^^^^
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/runner.py:250: in <lambda>
    lambda: runtest_hook(item=item, **kwds),
            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/nphqahjndjjkf246j94lxqbh32aydz5l-python3.14-pluggy-1.7.0/lib/python3.14/site-packages/pluggy/_caller.py:197: in __call__
    return self._hookexec(
/nix/store/nphqahjndjjkf246j94lxqbh32aydz5l-python3.14-pluggy-1.7.0/lib/python3.14/site-packages/pluggy/_manager.py:183: in _hookexec
    return self._inner_hookexec(hook_name, methods, kwargs, firstresult)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/logging.py:886: in pytest_runtest_teardown
    yield
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/capture.py:911: in pytest_runtest_teardown
    return (yield)
            ^^^^^
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/runner.py:199: in pytest_runtest_teardown
    item.session._setupstate.teardown_exact(nextitem)
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/runner.py:579: in teardown_exact
    raise exceptions[0]
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/runner.py:568: in teardown_exact
    fin()
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/fixtures.py:1235: in finish
    raise exceptions[0]
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/fixtures.py:1225: in finish
    fin()
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/fixtures.py:1083: in _teardown_yield_fixture
    next(it)
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/monkeypatch.py:62: in monkeypatch
    mpatch.undo()
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/monkeypatch.py:437: in undo
    delattr(obj, name)
E   AttributeError: '_CommandSurface' object has no attribute '_resolve_registries'
_________ ERROR at teardown of test_command_registered_and_advertised __________
[gw4] linux -- Python 3.14.11 /nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/runner.py:361: in from_call
    result: TResult | None = func()
                             ^^^^^^
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/runner.py:250: in <lambda>
    lambda: runtest_hook(item=item, **kwds),
            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/nphqahjndjjkf246j94lxqbh32aydz5l-python3.14-pluggy-1.7.0/lib/python3.14/site-packages/pluggy/_caller.py:197: in __call__
    return self._hookexec(
/nix/store/nphqahjndjjkf246j94lxqbh32aydz5l-python3.14-pluggy-1.7.0/lib/python3.14/site-packages/pluggy/_manager.py:183: in _hookexec
    return self._inner_hookexec(hook_name, methods, kwargs, firstresult)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/logging.py:886: in pytest_runtest_teardown
    yield
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/capture.py:911: in pytest_runtest_teardown
    return (yield)
            ^^^^^
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/runner.py:199: in pytest_runtest_teardown
    item.session._setupstate.teardown_exact(nextitem)
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/runner.py:579: in teardown_exact
    raise exceptions[0]
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/runner.py:568: in teardown_exact
    fin()
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/fixtures.py:1235: in finish
    raise exceptions[0]
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/fixtures.py:1225: in finish
    fin()
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/fixtures.py:1083: in _teardown_yield_fixture
    next(it)
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/monkeypatch.py:62: in monkeypatch
    mpatch.undo()
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/monkeypatch.py:437: in undo
    delattr(obj, name)
E   AttributeError: '_CommandSurface' object has no attribute '_resolve_registries'
_______________ ERROR at teardown of test_command_is_admin_gated _______________
[gw4] linux -- Python 3.14.11 /nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/runner.py:361: in from_call
    result: TResult | None = func()
                             ^^^^^^
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/runner.py:250: in <lambda>
    lambda: runtest_hook(item=item, **kwds),
            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/nphqahjndjjkf246j94lxqbh32aydz5l-python3.14-pluggy-1.7.0/lib/python3.14/site-packages/pluggy/_caller.py:197: in __call__
    return self._hookexec(
/nix/store/nphqahjndjjkf246j94lxqbh32aydz5l-python3.14-pluggy-1.7.0/lib/python3.14/site-packages/pluggy/_manager.py:183: in _hookexec
    return self._inner_hookexec(hook_name, methods, kwargs, firstresult)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/logging.py:886: in pytest_runtest_teardown
    yield
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/capture.py:911: in pytest_runtest_teardown
    return (yield)
            ^^^^^
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/runner.py:199: in pytest_runtest_teardown
    item.session._setupstate.teardown_exact(nextitem)
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/runner.py:579: in teardown_exact
    raise exceptions[0]
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/runner.py:568: in teardown_exact
    fin()
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/fixtures.py:1235: in finish
    raise exceptions[0]
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/fixtures.py:1225: in finish
    fin()
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/fixtures.py:1083: in _teardown_yield_fixture
    next(it)
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/monkeypatch.py:62: in monkeypatch
    mpatch.undo()
/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/monkeypatch.py:437: in undo
    delattr(obj, name)
E   AttributeError: '_CommandSurface' object has no attribute '_resolve_registries'
============================= slowest 10 durations =============================
1.55s call     tests/src/unit/test_auto_backup_e2e_isolation.py::test_e2e_collection_leaves_the_developer_home_alone
1.09s call     tests/src/unit/test_advanced_settings_coverage.py::test_no_unregistered_direct_env_reads
1.06s call     tests/src/unit/test_advanced_settings_coverage.py::test_env_only_list_has_no_dead_entries
0.51s call     tests/src/unit/test_card_review_round6.py::test_looping_editor_cannot_consume_later_cards_budget
0.40s call     tests/src/unit/test_bulk_operation_status_summary.py::test_bulk_wait_window_observes_completion_inside_it
0.30s call     tests/src/unit/test_config_write_lock.py::TestConfigWriteGuard::test_event_loop_stays_live_while_file_lock_blocks
0.25s call     tests/src/unit/policy/test_decisions.py::test_the_budget_covers_waiting_for_the_lock
0.23s call     tests/src/unit/test_action_discriminator.py::TestExplicitActionCreate::test_create_only_name_works
0.21s call     tests/src/unit/test_backup_bulk_delete_ui.py::test_bulk_delete_response_failure_shows_toast_and_refreshes_inventory[response1]
0.20s call     tests/src/unit/policy/test_decisions.py::test_an_abandoned_setup_leaves_no_subscription_behind
=========================== short test summary info ============================
SKIPPED [72] tests/src/unit/_js_harness.py:90: node not installed — install Node.js to run JS behaviour tests
SKIPPED [3] tests/src/unit/test_astro_setup_wizard_platforms.py:70: node not installed — install Node.js to run JS behaviour tests
SKIPPED [1] tests/src/unit/test_astro_setup_wizard_platforms.py:92: node not installed — install Node.js to run JS behaviour tests
SKIPPED [1] tests/src/unit/test_astro_setup_wizard_platforms.py:103: node not installed — install Node.js to run JS behaviour tests
SKIPPED [4] tests/src/unit/test_astro_setup_wizard_platforms.py:114: node not installed — install Node.js to run JS behaviour tests
SKIPPED [1] tests/src/unit/test_astro_setup_wizard_platforms.py:135: node not installed — install Node.js to run JS behaviour tests
SKIPPED [1] tests/src/unit/test_astro_setup_wizard_platforms.py:160: node not installed — install Node.js to run JS behaviour tests
ERROR tests/src/unit/test_component_helpers_list.py::TestHelpersList::test_listing_reports_stored_config_not_runtime_state - AttributeError: '_CommandSurface' object has no attribute '_resolve_registr...
ERROR tests/src/unit/test_component_ws_search.py::TestEntityJoins::test_domain_filter_applies_to_entities - AttributeError: '_CommandSurface' object has no attribute '_resolve_registr...
ERROR tests/src/unit/test_component_ws_search.py::TestEntityJoins::test_state_filter - AttributeError: '_CommandSurface' object has no attribute '_resolve_registr...
ERROR tests/src/unit/test_component_helpers_list.py::TestHelpersList::test_rename_shows_current_values_issue_1794 - AttributeError: '_CommandSurface' object has no attribute '_resolve_registr...
ERROR tests/src/unit/test_component_ws_search.py::TestEntityJoins::test_area_filter_by_name_or_id - AttributeError: '_CommandSurface' object has no attribute '_resolve_registr...
ERROR tests/src/unit/test_component_helpers_list.py::TestHelpersList::test_helper_without_state_is_still_listed - AttributeError: '_CommandSurface' object has no attribute '_resolve_registr...
ERROR tests/src/unit/test_component_automation_client.py::TestCrossSeam::test_server_sends_the_command_the_component_registers - AttributeError: '_CommandSurface' object has no attribute '_resolve_registr...
ERROR tests/src/unit/test_component_automation_config.py::test_command_registered_and_advertised - AttributeError: '_CommandSurface' object has no attribute '_resolve_registr...
ERROR tests/src/unit/test_component_automation_config.py::test_command_is_admin_gated - AttributeError: '_CommandSurface' object has no attribute '_resolve_registr...
!!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 9 failures !!!!!!!!!!!!!!!!!!!!!!!!!!!
!!!!!!!!!!!! xdist.dsession.Interrupted: stopping after 3 failures !!!!!!!!!!!!!
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.68, NixOS, 27.05 (Axolotl), 27.05pre1143924.bd6661d87362`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(shawn): `""`
 - nixpkgs: `/nix/store/mzfx8610sy7x0nvy8lr2ykkhzbsz91sv-source`

### Notify maintainers

@JamieMagee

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
GitHub: https://github.com/NixOS/nixpkgs/issues/607439
