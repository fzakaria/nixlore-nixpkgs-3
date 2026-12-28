From: "VTimofeenko" <VTimofeenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python314Packages.aioruckus
Date: Mon, 28 Dec 2026 18:50:36 +0000
Message-ID: <608610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608610
X-GitHub-Login: VTimofeenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228185036.1lRHemXyddr3kdXIiOQ_n6aABLd7HCqyWwYCcRKkDSg@z>

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

1. `nix build --no-link nixpkgs-unstable#python314Packages.aioruckus`
2. Observe error in log

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
       > Executing pythonMetadataCheckPhase
       > Running phase: pytestCheckPhase
       > Executing pytestCheckPhase
       > pytest flags: -m pytest -k not\ \(test_ap_info\)\ and\ not\ \(test_authentication_error\)\ and\ not\ \(test_connect_success\)\ and\ not\ \(test_current_active_clients\)\ and\ not\ \(test_mesh_info\)\ and\ not\ \(test_system_info\)\ and\ not\ \(test_r1_connect_no_webserver_error\)
       > INTERNALERROR> Traceback (most recent call last):
       > INTERNALERROR>   File "/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/main.py", line 329, in wrap_session
       > INTERNALERROR>     config._do_configure()
       > INTERNALERROR>     ~~~~~~~~~~~~~~~~~~~~^^
       > INTERNALERROR>   File "/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/config/__init__.py", line 1370, in _do_configure
       > INTERNALERROR>     self.hook.pytest_configure.call_historic(kwargs=dict(config=self))
       > INTERNALERROR>     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^
       > INTERNALERROR>   File "/nix/store/nphqahjndjjkf246j94lxqbh32aydz5l-python3.14-pluggy-1.7.0/lib/python3.14/site-packages/pluggy/_caller.py", line 222, in call_historic
       > INTERNALERROR>     res = self._hookexec(self.name, self._hookimpls.copy(), kwargs, False)
       > INTERNALERROR>   File "/nix/store/nphqahjndjjkf246j94lxqbh32aydz5l-python3.14-pluggy-1.7.0/lib/python3.14/site-packages/pluggy/_manager.py", line 183, in _hookexec
       > INTERNALERROR>     return self._inner_hookexec(hook_name, methods, kwargs, firstresult)
       > INTERNALERROR>            ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       > INTERNALERROR>   File "/nix/store/nphqahjndjjkf246j94lxqbh32aydz5l-python3.14-pluggy-1.7.0/lib/python3.14/site-packages/pluggy/_execution.py", line 195, in _multicall
       > INTERNALERROR>     raise exception
       > INTERNALERROR>   File "/nix/store/nphqahjndjjkf246j94lxqbh32aydz5l-python3.14-pluggy-1.7.0/lib/python3.14/site-packages/pluggy/_execution.py", line 147, in _multicall
       > INTERNALERROR>     res = hook_impl.function(*args)
       > INTERNALERROR>   File "/nix/store/x9fiih63kvvqszhml7am9xf29calsgav-python3.14-pytest-asyncio-1.5.0/lib/python3.14/site-packages/pytest_asyncio/plugin.py", line 306, in pytest_configure
       > INTERNALERROR>     warnings.warn(PytestDeprecationWarning(_DEFAULT_FIXTURE_LOOP_SCOPE_UNSET))
       > INTERNALERROR>     ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       > INTERNALERROR> pytest.PytestDeprecationWarning: The configuration option "asyncio_default_fixture_loop_scope" is unset.
       > INTERNALERROR> The event loop scope for asynchronous fixtures will default to the fixture scope. Future versions of pytest-asyncio will default the loop scope for asynchronous fixtures to "function" scope. Set the default fixture loop scope explicitly in order to avoid unexpected behavior in the future. Valid fixture loop scopes are: "function", "class", "module", "package", "session". Set it to "fixture-scope" to keep the current behavior.
       For full logs, run:
         nix log /nix/store/xz4v2j5xqirx52lmwyg1v8ffc01igy2m-python3.14-aioruckus-0.49.drv

```

### Additional context

My home-assistant install pulls in `ruckus_unleashed` component which needs `aioruckus`. Looks like the main error is

    pytest.PytestDeprecationWarning: The configuration option "asyncio_default_fixture_loop_scope" is unset.

which (if my understanding is correct) gets promoted to an error due to not matching the [filterwarnings](https://github.com/ms264556/aioruckus/blob/main/pyproject.toml#L81) of `"error"|"ignore::DeprecationWarning:aiohttp.*"`.

Fix that worked for me is adding `"-o" "asyncio_default_fixture_loop_scope=function"` to the `pytestFlags`. Nevermind `doInstallCheck`.

```patch
{
   services.home-assistant = {
     enable = true;
-    package = pkgs-unstable.home-assistant.overrideAttrs { doInstallCheck = false; };
+    # TODO: drop aioruckus override once nixpkgs fixes pytest-asyncio 1.5.0
+    # PytestDeprecationWarning (asyncio_default_fixture_loop_scope unset + filterwarnings=error).
+    package =
+      (pkgs-unstable.home-assistant.override {
+        packageOverrides = _self: super: {
+          aioruckus = super.aioruckus.overridePythonAttrs (old: {
+            pytestFlags = (old.pytestFlags or [ ]) ++ [
+              "-o"
+              "asyncio_default_fixture_loop_scope=function"
+            ];
+          });
+        };
+      }).overrideAttrs
+        { doInstallCheck = false; };
     extraComponents = [
       "isal"
       # Components required to complete the onboarding
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.9, NixOS, 26.11 (Zokor), 26.11.20261227.6aa7b2c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"nixos"`
 - channels(spacecadet): `"nix-unstable"`
 - nixpkgs: `/nix/store/fz4ln015f32x8dikw3wzak1dl15ig66w-source`


### Notify maintainers

@fabaff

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
GitHub: https://github.com/NixOS/nixpkgs/issues/608610
