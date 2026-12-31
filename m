From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.thinqconnect: 1.0.15 -> 1.0.16
Date: Thu, 31 Dec 2026 14:45:13 +0000
Message-ID: <609830.c8257109519@nixpkgs.nixlore.dev>
In-Reply-To: <609830@nixpkgs.nixlore.dev>
References: <609830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609830#issuecomment-8257109519
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 609830`
Commit: `3058b88dc87ccf6ee8b89d65a8ea61f6a1a491c7`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- tests.home-assistant-components.lg_thinq

  ✅ 1 package built:

- python314Packages.thinqconnect

---

tests.home-assistant-components.lg_thinq
<pre>  /build/source/homeassistant/components/http/auth.py:147: NotAppKeyWarning: It is recommended to use web.RequestKey instances for keys.
  https://docs.aiohttp.org/en/stable/web_advanced.html#request-s-storage
    request[KEY_HASS_USER] = refresh_token.user

tests/components/lg_thinq/test_diagnostics.py::test_diagnostics[air_conditioner]
  /build/source/homeassistant/components/http/auth.py:148: NotAppKeyWarning: It is recommended to use web.RequestKey instances for keys.
  https://docs.aiohttp.org/en/stable/web_advanced.html#request-s-storage
    request[KEY_HASS_REFRESH_TOKEN_ID] = refresh_token.id

tests/components/lg_thinq/test_diagnostics.py::test_diagnostics[air_conditioner]
  /build/source/homeassistant/components/http/auth.py:250: NotAppKeyWarning: It is recommended to use web.RequestKey instances for keys.
  https://docs.aiohttp.org/en/stable/web_advanced.html#request-s-storage
    request[KEY_AUTHENTICATED] = authenticated

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
80 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/lg_thinq/test_init.py::test_device_not_connected[washer] - assert &#x27;Error fetching&#x27; not in &#x27;2026-12-31 ...e -&gt; False\n&#x27;
=================== 1 failed, 63 passed, 6 warnings in 4.67s ===================</pre>
