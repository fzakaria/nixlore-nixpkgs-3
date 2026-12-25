From: "AZMCode" <AZMCode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mcp-nixos: Build is broken
Date: Fri, 25 Dec 2026 19:42:10 +0000
Message-ID: <607352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607352
X-GitHub-Login: AZMCode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

Package build for `mcp-nixos` is broken, due to a breakage in `fastmcp`, yet the package is not marked as broken, at least under `cdaea047fcab9e534ffff5011e32872ec500665d`, which ATM is the head of `nixos-unstable`

### Steps to reproduce

Build the package under an `x86_64-linux` PC.

### Minimal reproducer
```nix
nix build --no-link github:nixos/nixpkgs/cdaea047fcab9e534ffff5011e32872ec500665d#mcp-nixos
-nixos
```
### Expected behaviour

The package builds, or the package is marked as broken.

### Screenshots

![Broken Build](https://files.catbox.moe/hm2ura.png)

### Relevant log output
```console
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
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/5k44skjm46cvz4aaf1l0p6wn0lmzbaz8-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/v3-notes/visibility.md"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/1awd4bdh2g56n1s0v26wh70iq4k35d6s-6be0ac8e15d35ff8f5121266855bc34c1158c9a1.patch
patching file fastmcp_slim/fastmcp/tools/function_tool.py
Hunk #1 succeeded at 166 (offset -7 lines).
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Setting UV_DYNAMIC_VERSIONING_BYPASS to 3.4.7
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built fastmcp-3.4.7-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for fastmcp-3.4.7-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing pypaInstallPhase
Successfully installed fastmcp-3.4.7-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
@nix { "action": "setPhase", "phase": "pythonOutputDistPhase" }
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/b364sy3h75fjlnmxy5rxn4ch6vh2dcmx-python3.14-fastmcp-3.4.7-dist
checking for references to /build/ in /nix/store/b364sy3h75fjlnmxy5rxn4ch6vh2dcmx-python3.14-fastmcp-3.4.7-dist...
patching script interpreter paths in /nix/store/b364sy3h75fjlnmxy5rxn4ch6vh2dcmx-python3.14-fastmcp-3.4.7-dist
shrinking RPATHs of ELF executables and libraries in /nix/store/bhi8rhrk7y8cpggr5b93cp4dh662dlhg-python3.14-fastmcp-3.4.7
checking for references to /build/ in /nix/store/bhi8rhrk7y8cpggr5b93cp4dh662dlhg-python3.14-fastmcp-3.4.7...
patching script interpreter paths in /nix/store/bhi8rhrk7y8cpggr5b93cp4dh662dlhg-python3.14-fastmcp-3.4.7
stripping (with command strip and flags -S -p) in /nix/store/bhi8rhrk7y8cpggr5b93cp4dh662dlhg-python3.14-fastmcp-3.4.7/lib
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Running phase: pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
Running phase: pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: fastmcp
Running phase: pythonMetadataCheckPhase
@nix { "action": "setPhase", "phase": "pythonMetadataCheckPhase" }
Executing pythonMetadataCheckPhase
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
pytest flags: -m pytest --ignore-glob=tests/apps --ignore-glob=tests/test_apps_prefab.py --ignore-glob=tests/test_fastmcp_app.py --ignore-glob=tests/client/test_stdio.py -k not\ \(test_github_api_schema_performance\)\ and\ not\ \(test_single_server_config_include_tags_filtering\)\ and\ not\ \(test_run_mcp_config\)\ and\ not\ \(test_uv_transport\)\ and\ not\ \(test_uv_transport_module\)\ and\ not\ \(test_nested_streamable_http_server_resolves_correctly\)\ and\ not\ \(TestPrefabAppConfig\)\ and\ not\ \(test_doc_examples_quality\)\ and\ not\ \(test_run_dev_apps_with_host\)\ and\ not\ \(test_run_dev_apps_log_panel_propagation\)\ and\ not\ \(test_temporary_settings\)\ and\ not\ \(test_multi_client\)\ and\ not\ \(test_multi_server\)\ and\ not\ \(test_server_starts_without_auth\)\ and\ not\ \(test_canonical_multi_client_with_transforms\)\ and\ not\ \(test_unauthorized_access\)\ and\ not\ \(test_medium_schema_performance\)\ and\ not\ \(test_rate_limiting_recovery_over_time\)\ and\ not\ \(test_rate_limiting_with_different_operations\)\ and\ not\ \(test_timeout\)\ and\ not\ \(test_convert_messages_with_tool_use_content\)\ and\ not\ \(test_convert_sampling_messages_to_anthropic_messages\)\ and\ not\ \(test_convert_single_image_content_to_anthropic_message\)\ and\ not\ \(test_convert_list_content_with_image_and_text\)\ and\ not\ \(test_convert_messages_with_tool_result_content\) --numprocesses=12
============================= test session starts ==============================
platform linux -- Python 3.14.11, pytest-9.2.0, pluggy-1.7.0
rootdir: /build/source
configfile: pyproject.toml
testpaths: tests
plugins: anyio-4.16.0, inline-snapshot-0.37.0, asyncio-1.5.0, examples-0.0.18, platformdirs-4.14.5, httpx-0.36.0, rerunfailures-16.7, timeout-2.5.0, xdist-3.8.0
asyncio: mode=Mode.AUTO, debug=False, asyncio_default_fixture_loop_scope=function, asyncio_default_test_loop_scope=function
timeout: 50.0s
timeout method: signal
timeout func_only: False
12 workers [5808 items]  ipped                                                 
........................................................................ [  1%]
........................................................................ [  2%]
........................................................................ [  3%]
........................................................................ [  4%]
........................................................................ [  6%]
........................................................................ [  7%]
........................................................................ [  8%]
........................................................................ [  9%]
........................................................................ [ 11%]
.....................................................................x.. [ 12%]
..............................x..............................x.......... [ 13%]
...................x...........................x....................x... [ 14%]
..............s....s......s.......................x..................... [ 16%]
.....x...............................x.................................. [ 17%]
........................................................................ [ 18%]
........................................x........x......x......x........ [ 19%]
........................................................................ [ 21%]
........................................................................ [ 22%]
........................................................................ [ 23%]
........................................................................ [ 24%]
........................................................................ [ 26%]
........................................................................ [ 27%]
........................................................................ [ 28%]
...................x.................................................... [ 29%]
........................................................................ [ 30%]
........................................................................ [ 32%]
...............................s........................................ [ 33%]
........................................................................ [ 34%]
........................................................................ [ 35%]
........................................................................ [ 37%]
........................................................................ [ 38%]
........................................................................ [ 39%]
........................................................................ [ 40%]
........................................................................ [ 42%]
........................................................................ [ 43%]
........................................................................ [ 44%]
........................................................................ [ 45%]
........................................................................ [ 47%]
........................................................................ [ 48%]
........................................................................ [ 49%]
........................................................................ [ 50%]
........................................................................ [ 52%]
........................................................................ [ 53%]
........................................................................ [ 54%]
........................................................................ [ 55%]
........................................................................ [ 57%]
........................................................................ [ 58%]
........................................................................ [ 59%]
........................................................................ [ 60%]
........................................................................ [ 61%]
........................................................................ [ 63%]
........................................................................ [ 64%]
........................................................................ [ 65%]
........................................................................ [ 66%]
........................................................................ [ 68%]
........................................................................ [ 69%]
........................................................................ [ 70%]
........................................................................ [ 71%]
........................................................................ [ 73%]
........................................................................ [ 74%]
........................................................................ [ 75%]
................................................s....................... [ 76%]
........................................................................ [ 78%]
........................................................................ [ 79%]
........................................................................ [ 80%]
.........................................s.............................. [ 81%]
........................................................................ [ 83%]
........................................................................ [ 84%]
........................................................................ [ 85%]
........................................................................ [ 86%]
........................................................................ [ 88%]
........................................................................ [ 89%]
........................................................................ [ 90%]
........................................................................ [ 91%]
........................................................................ [ 92%]
........................................................................ [ 94%]
........................................................................ [ 95%]
........................................................................ [ 96%]
........................................................................ [ 97%]
.................................................................F...... [ 99%]
................................................                         [100%]
=================================== FAILURES ===================================
______________ TestOAuthProxyStorage.test_storage_data_structure _______________
[gw5] linux -- Python 3.14.11 /nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14

self = <tests.server.auth.test_oauth_proxy_storage.TestOAuthProxyStorage object at 0x7fffe5a227a0>
jwt_verifier = <Mock id='140737026521952'>
temp_storage = <key_value.aio.stores.filetree.store.FileTreeStore object at 0x7fffe3c2cfc0>

    async def test_storage_data_structure(self, jwt_verifier, temp_storage):
        """Test that storage uses proper structured format."""
        proxy = self.create_proxy(jwt_verifier, storage=temp_storage)
    
        client_info = OAuthClientInformationFull(
            client_id="structured-client",
            client_secret="secret",
            redirect_uris=[AnyUrl("http://localhost:8080/callback")],
        )
        await proxy.register_client(client_info)
    
        # Check raw storage data
        raw_data = await temp_storage.get(
            collection="mcp-oauth-proxy-clients", key="structured-client"
        )
        assert raw_data is not None
>       assert raw_data == snapshot(
            {
                "redirect_uris": ["http://localhost:8080/callback"],
                "token_endpoint_auth_method": "none",
                "grant_types": ["authorization_code", "refresh_token"],
                "response_types": ["code"],
                "scope": "read write",
                "client_name": None,
                "client_uri": None,
                "logo_uri": None,
                "contacts": None,
                "tos_uri": None,
                "policy_uri": None,
                "jwks_uri": None,
                "jwks": None,
                "software_id": None,
                "software_version": None,
                "client_id": "structured-client",
                "client_secret": None,
                "client_id_issued_at": None,
                "client_secret_expires_at": None,
                "allowed_redirect_uri_patterns": None,
                "cimd_document": None,
                "cimd_fetched_at": None,
            }
        )
E       AssertionError: assert {'allowed_red...-client', ...} == {'redirect_ur...['code'], ...}
E         
E         Omitting 22 identical items, use -vv to show
E         Left contains 1 more item:
E         {'issuer': None}
E         Use -v to get more diff

tests/server/auth/test_oauth_proxy_storage.py:187: AssertionError
----------------------------- Captured stderr call -----------------------------
                    WARNING  jwt_signing_key is less than 12        proxy.py:499
                             characters; it is recommended to use a             
                             longer. string for the key derivation.             
------------------------------ Captured log call -------------------------------
WARNING  fastmcp.server.auth.oauth_proxy.proxy:proxy.py:499 jwt_signing_key is less than 12 characters; it is recommended to use a longer. string for the key derivation.
=============================== warnings summary ===============================
../../nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/config/__init__.py:1636: 13 warnings
  /nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/config/__init__.py:1636: PytestConfigWarning: Unknown config option: env
  
    self._warn_or_fail_if_strict(f"Unknown config option: {key}\n")

../../nix/store/9bj3ba6k7bbyblnbzh5q5w3j81r7xvma-python3.14-google-genai-2.33.0/lib/python3.14/site-packages/google/genai/types.py:42: 12 warnings
  /nix/store/9bj3ba6k7bbyblnbzh5q5w3j81r7xvma-python3.14-google-genai-2.33.0/lib/python3.14/site-packages/google/genai/types.py:42: DeprecationWarning: '_UnionGenericAlias' is deprecated and slated for removal in Python 3.17
    VersionedUnionType = Union[builtin_types.UnionType, _UnionGenericAlias]

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/server/auth/test_oauth_proxy_storage.py::TestOAuthProxyStorage::test_storage_data_structure - AssertionError: assert {'allowed_red...-client', ...} == {'redirect_ur...['...
= 1 failed, 5787 passed, 8 skipped, 14 xfailed, 25 warnings in 81.69s (0:01:21) =
```
### Additional context

This is a bug in underlying fastmcp, it appears. `fastmcp-slim` appears to be marked broken, but main `fastmcp` is not.

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.63, NixOS, 26.11 (Zokor), 26.11.20261113.d5cc683`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/zgkk0imi2fznmsxxj9y9rhhjsf1fy2b6-source`
```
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
GitHub: https://github.com/NixOS/nixpkgs/issues/607352
