From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ical: 14.3.1 -> 14.6.0
Date: Sun, 27 Dec 2026 18:59:25 +0000
Message-ID: <602116.c8128026252@nixpkgs.nixlore.dev>
In-Reply-To: <602116@nixpkgs.nixlore.dev>
References: <602116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602116#issuecomment-8128026252
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 602116`
Commit: `a28c24dc5a5018e9acfae3b46d50861deddc0491`

---
### `x86_64-linux`

  ❌ 4 packages failed to build:

- python314Packages.aioautomower
- tests.home-assistant-components.remote_calendar
- tests.home-assistant-components.local_calendar
- tests.home-assistant-components.husqvarna_automower

  ✅ 6 packages built:

- python314Packages.gcal-sync
- python314Packages.ical
- python314Packages.pyrainbird
- tests.home-assistant-components.google
- tests.home-assistant-components.rainbird
- tests.home-assistant-components.local_todo

---

Error logs: `x86_64-linux`

python314Packages.aioautomower
<pre>Running phase: patchPhase
Executing pyprojectVersionPatchPhase
Changing version in pyproject.toml from &#x27;0.0.0&#x27; to &#x27;3.2.0&#x27;.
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
Successfully built aioautomower-3.2.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for aioautomower-3.2.0-py3-none-any.whl
  - python-dateutil&lt;3,&gt;=2.9.0.post0 not satisfied by version 4.0.0</pre>

tests.home-assistant-components.remote_calendar
<pre>  /build/source/homeassistant/components/http/auth.py:147: NotAppKeyWarning: It is recommended to use web.RequestKey instances for keys.
  https://docs.aiohttp.org/en/stable/web_advanced.html#request-s-storage
    request[KEY_HASS_USER] = refresh_token.user

tests/components/remote_calendar/test_calendar.py::test_api_date_time_event[ics_content0]
  /build/source/homeassistant/components/http/auth.py:148: NotAppKeyWarning: It is recommended to use web.RequestKey instances for keys.
  https://docs.aiohttp.org/en/stable/web_advanced.html#request-s-storage
    request[KEY_HASS_REFRESH_TOKEN_ID] = refresh_token.id

tests/components/remote_calendar/test_calendar.py::test_api_date_time_event[ics_content0]
  /build/source/homeassistant/components/http/auth.py:250: NotAppKeyWarning: It is recommended to use web.RequestKey instances for keys.
  https://docs.aiohttp.org/en/stable/web_advanced.html#request-s-storage
    request[KEY_AUTHENTICATED] = authenticated

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
3 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/remote_calendar/test_calendar.py::test_empty_calendar - AttributeError: &#x27;NoneType&#x27; object has no attribute &#x27;app&#x27;
================== 1 failed, 60 passed, 54 warnings in 3.34s ===================</pre>

tests.home-assistant-components.local_calendar
<pre>    request[KEY_HASS_USER] = refresh_token.user

tests/components/local_calendar/test_calendar.py::test_empty_calendar
  /build/source/homeassistant/components/http/auth.py:148: NotAppKeyWarning: It is recommended to use web.RequestKey instances for keys.
  https://docs.aiohttp.org/en/stable/web_advanced.html#request-s-storage
    request[KEY_HASS_REFRESH_TOKEN_ID] = refresh_token.id

tests/components/local_calendar/test_calendar.py::test_empty_calendar
  /build/source/homeassistant/components/http/auth.py:250: NotAppKeyWarning: It is recommended to use web.RequestKey instances for keys.
  https://docs.aiohttp.org/en/stable/web_advanced.html#request-s-storage
    request[KEY_AUTHENTICATED] = authenticated

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
2 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/local_calendar/test_calendar.py::test_invalid_all_day_event[negative] - AssertionError: assert 400 == &lt;HTTPStatus.OK: 200&gt;
FAILED tests/components/local_calendar/test_calendar.py::test_invalid_event_duration[negative] - AssertionError: assert 400 == &lt;HTTPStatus.OK: 200&gt;
FAILED tests/components/local_calendar/test_config_flow.py::test_form_import_ics - AssertionError: assert &lt;FlowResultType.FORM: &#x27;form&#x27;&gt; is &lt;FlowResultType.CRE...
================== 3 failed, 58 passed, 65 warnings in 4.64s ===================</pre>
