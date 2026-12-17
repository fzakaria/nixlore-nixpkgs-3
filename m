From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-roborock: 7.26.1 -> 7.41.0
Date: Thu, 17 Dec 2026 08:16:31 +0000
Message-ID: <603555.c7799732272@nixpkgs.nixlore.dev>
In-Reply-To: <603555@nixpkgs.nixlore.dev>
References: <603555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603555#issuecomment-7799732272
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 603555`
Commit: `fd9ce1289551b896ea2e657b01234fc73208cf16`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- tests.home-assistant-components.roborock

  ✅ 2 packages built:

- python314Packages.python-roborock
- python313Packages.python-roborock

---

tests.home-assistant-components.roborock
<pre>tests/components/roborock/test_diagnostics.py: 4 warnings
tests/components/roborock/test_image.py: 58 warnings
tests/components/roborock/test_init.py: 101 warnings
tests/components/roborock/test_number.py: 24 warnings
tests/components/roborock/test_select.py: 137 warnings
tests/components/roborock/test_sensor.py: 60 warnings
tests/components/roborock/test_switch.py: 168 warnings
tests/components/roborock/test_time.py: 36 warnings
tests/components/roborock/test_vacuum.py: 434 warnings
  /nix/store/7sf32wwbwrkiaavk3b71d6xylaksdcjw-python3.14-python-roborock-7.41.0/lib/python3.14/site-packages/roborock/data/v1/v1_containers.py:276: DeprecationWarning: StatusV2.dock_state is deprecated and will be removed in a future release. Use StatusTrait.dock_state or get_dock_state instead.
    return self.dock_state == RoborockDockState.charging

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
1 snapshot failed. 140 snapshots passed. 121 snapshots unused.

Re-run pytest with --snapshot-update to delete unused snapshots.
=========================== short test summary info ============================
FAILED tests/components/roborock/test_sensor.py::test_sensors - AssertionError: assert [+ received] == [- snapshot]
================ 1 failed, 310 passed, 2424 warnings in 19.24s =================</pre>
