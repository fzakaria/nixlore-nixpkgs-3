From: "seberm" <seberm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.yoto-api: 4.6.0 -> 4.6.1
Date: Tue, 17 Nov 2026 21:38:41 +0000
Message-ID: <589220.r5947040622@nixpkgs.nixlore.dev>
In-Reply-To: <589220@nixpkgs.nixlore.dev>
References: <589220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589220#pullrequestreview-5947040622
X-GitHub-Login: seberm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261117213841.8KS6qwmuJxAbZ2vDYHLdwYejF9qPAQCYscJq1W-Yb5U@z>

Changes requested.

Hello, I've tested the changes. Let's wait until the HA bumps the pin. Also, `doCheck = false` can be dropped now - see the review below.

---

This breaks `home-assistant.tests.components.yoto`: `test_entry_diagnostics` fails its snapshot because 4.6.0 adds `YotoPlayer.sleep_timer_ends_at` (HA 2026.11.1 pins `yoto-api==4.5.1`). Please disable that test via `extraDisabledTests.yoto` in `pkgs/servers/home-assistant/tests.nix`, or wait for HA to bump the pin.

Also, upstream now has a mocked unit-test suite, so `doCheck = false` is no longer needed. Only `tests/e2e` hits the real API. Tested locally: 158 passed.

```nix
  nativeCheckInputs = [
    pytest-asyncio
    pytestCheckHook
    pytz
  ];

  # End-to-end tests require access to and authentication with the Yoto API (api.yotoplay.com).
  disabledTestPaths = [ "tests/e2e" ];
```

(plus `pytest-asyncio`, `pytestCheckHook` and `pytz` in the function arguments, and drop `doCheck = false`).

Assisted-by: Claude Code (claude-opus-5-5)
