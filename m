From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ytmusicapi: 1.12.4 -> 1.12.5
Date: Sun, 27 Dec 2026 20:08:33 +0000
Message-ID: <607402.c8129362152@nixpkgs.nixlore.dev>
In-Reply-To: <607402@nixpkgs.nixlore.dev>
References: <607402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607402#issuecomment-8129362152
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 607402`
Commit: `867b08a206120fd68284464fdfb7ff281597e051`

---
### `x86_64-linux`

  ❌ 3 packages failed to build:

- mopidy-ytmusic (mopidyPackages.mopidy-ytmusic)
- shira
- music-assistant

  ✅ 8 packages built:

- mopidy-youtube (mopidyPackages.mopidy-youtube)
- python314Packages.ytmusicapi
- monophony
- kdePackages.audiotube
- python315Packages.ytmusicapi
- ytmdl
- spotdl
- python314Packages.beets-ytimport

---

Error logs: `x86_64-linux`

mopidy-ytmusic
<pre>checking for references to /build/ in /nix/store/2kqwghbc4ihkmfarbjc3varsgbpmywiw-mopidy-ytmusic-0.3.9-dist...
patching script interpreter paths in /nix/store/2kqwghbc4ihkmfarbjc3varsgbpmywiw-mopidy-ytmusic-0.3.9-dist
shrinking RPATHs of ELF executables and libraries in /nix/store/vc79dx23767ra20r8b16ldnfssfywqvg-mopidy-ytmusic-0.3.9
checking for references to /build/ in /nix/store/vc79dx23767ra20r8b16ldnfssfywqvg-mopidy-ytmusic-0.3.9...
patching script interpreter paths in /nix/store/vc79dx23767ra20r8b16ldnfssfywqvg-mopidy-ytmusic-0.3.9
stripping (with command strip and flags -S -p) in /nix/store/vc79dx23767ra20r8b16ldnfssfywqvg-mopidy-ytmusic-0.3.9/lib
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: mopidy_ytmusic
/nix/store/vc79dx23767ra20r8b16ldnfssfywqvg-mopidy-ytmusic-0.3.9/lib/python3.14/site-packages/mopidy_ytmusic/__init__.py:4: UserWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html. The pkg_resources package is slated for removal as early as 2025-11-30. Refrain from using this package or pin to Setuptools&lt;81.
  import pkg_resources
Running phase: pythonMetadataCheckPhase
Executing pythonMetadataCheckPhase
The &#x27;mopidy-ytmusic&#x27; derivation has version &#x27;0.3.9&#x27; but .dist-info/METADATA specifies version &#x27;0.3.8&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

shira
<pre>patching script interpreter paths in /nix/store/rc9f821ygph11r3x9c8hw64b15939jn7-shira-1.8.5
stripping (with command strip and flags -S -p) in /nix/store/rc9f821ygph11r3x9c8hw64b15939jn7-shira-1.8.5/lib /nix/store/rc9f821ygph11r3x9c8hw64b15939jn7-shira-1.8.5/bin
Rewriting #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14 to #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11
wrapping `/nix/store/rc9f821ygph11r3x9c8hw64b15939jn7-shira-1.8.5/bin/shiradl&#x27;...
Rewriting #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14 to #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11
wrapping `/nix/store/rc9f821ygph11r3x9c8hw64b15939jn7-shira-1.8.5/bin/mbtag&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Running phase: pythonMetadataCheckPhase
Executing pythonMetadataCheckPhase
No package metadata was found for shira
This usually means that the derivation&#x27;s pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
Use the normalized name for the derivation&#x27;s pname and its attribute name in python3Packages.
See https://packaging.python.org/en/latest/specifications/name-normalization/.</pre>

music-assistant
<pre>=============================== warnings summary ===============================
tests/controllers/config/test_filesystem_consolidation.py::test_a_source_converts_and_mounts_in_a_start_under_a_supervisor
  /build/source/music_assistant/helpers/webserver.py:165: DeprecationWarning: Changing state of started or joined application is deprecated
    self._webapp[&quot;ingress_site&quot;] = ingress_tcp_site_params

tests/providers/alexa/test_echo_position.py: 16 warnings
  /build/source/music_assistant/providers/alexa/__init__.py:214: DeprecationWarning: BasicAuth is deprecated and will be removed in aiohttp 4.0; use aiohttp.encode_basic_auth() with headers={&#x27;Authorization&#x27;: ...} instead
    auth = BasicAuth(str(username), str(password))

tests/providers/alexa/test_echo_position.py::test_playback_state_request_uses_the_skill_api
  /build/source/tests/providers/alexa/test_echo_position.py:212: DeprecationWarning: BasicAuth is deprecated and will be removed in aiohttp 4.0; use aiohttp.encode_basic_auth() with headers={&#x27;Authorization&#x27;: ...} instead
    assert kwargs[&quot;auth&quot;] == aiohttp.BasicAuth(&quot;user&quot;, &quot;secret&quot;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
53 snapshots passed.
=========================== short test summary info ============================
FAILED tests/scenarios/test_group_power_on.py::test_a_start_of_a_group_that_plays_waits_for_its_members[queue play-fixed sync group] - tests.scenarios.harness.ScenarioError: The loop did not get quiet in 5.0 s:...
ERROR tests/scenarios/test_group_power_on.py::test_a_start_of_a_group_that_plays_waits_for_its_members[queue play-fixed sync group] - tests.scenarios.harness.ScenarioError: The server reported a failure:
= 1 failed, 35982 passed, 36 skipped, 18 warnings, 1 error in 2541.21s (0:42:21) =</pre>
