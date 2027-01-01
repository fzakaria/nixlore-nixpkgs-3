From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.axis: 75 -> 76
Date: Fri, 01 Jan 2027 12:10:33 +0000
Message-ID: <610117.c8280683175@nixpkgs.nixlore.dev>
In-Reply-To: <610117@nixpkgs.nixlore.dev>
References: <610117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610117#issuecomment-8280683175
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 610117`
Commit: `38df423cd97b271d4e8b58c9fd0af26b64fff88a`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- tests.home-assistant-components.axis

  ✅ 1 package built:

- python314Packages.axis

---

tests.home-assistant-components.axis
<pre>  /build/source/homeassistant/components/http/auth.py:147: NotAppKeyWarning: It is recommended to use web.RequestKey instances for keys.
  https://docs.aiohttp.org/en/stable/web_advanced.html#request-s-storage
    request[KEY_HASS_USER] = refresh_token.user

tests/components/axis/test_camera.py::test_camera_stream_closed_on_unload[basic]
  /build/source/homeassistant/components/http/auth.py:148: NotAppKeyWarning: It is recommended to use web.RequestKey instances for keys.
  https://docs.aiohttp.org/en/stable/web_advanced.html#request-s-storage
    request[KEY_HASS_REFRESH_TOKEN_ID] = refresh_token.id

tests/components/axis/test_camera.py::test_camera_stream_closed_on_unload[basic]
  /build/source/homeassistant/components/http/auth.py:250: NotAppKeyWarning: It is recommended to use web.RequestKey instances for keys.
  https://docs.aiohttp.org/en/stable/web_advanced.html#request-s-storage
    request[KEY_AUTHENTICATED] = authenticated

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
39 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/axis/test_config_flow.py::test_flow_aborts_if_no_serial_number[404] - AssertionError: No mock registered for GET http://1.2.3.4/axis-cgi/usergrou...
================== 1 failed, 94 passed, 62 warnings in 8.07s ===================</pre>
