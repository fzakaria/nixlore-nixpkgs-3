From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyvicare: 2.67.0 -> 2.69.0
Date: Thu, 17 Dec 2026 08:17:35 +0000
Message-ID: <603551.c7799756856@nixpkgs.nixlore.dev>
In-Reply-To: <603551@nixpkgs.nixlore.dev>
References: <603551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603551#issuecomment-7799756856
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 603551`
Commit: `8575987722c7d3610f322a4d732c8a87774fba11`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- tests.home-assistant-components.vicare

  ✅ 2 packages built:

- python314Packages.pyvicare
- python313Packages.pyvicare

---

tests.home-assistant-components.vicare
<pre>tests/components/vicare/test_init.py::test_setup_entry_rate_limited
tests/components/vicare/test_select.py::test_api_error_logged_on_the_edge
tests/components/vicare/test_utils.py::test_retry_after_from[2026-09-08 20:00:04+00:00-floor0-14400.144]
tests/components/vicare/test_utils.py::test_retry_after_from[2026-09-09 01:00:04+00:00-floor1-60]
tests/components/vicare/test_utils.py::test_retry_after_from[2026-09-09 01:00:04+00:00-floor2-180]
tests/components/vicare/test_utils.py::test_retry_after_from[2026-09-06 00:00:04+00:00-floor3-86400]
  /nix/store/gqyskkm48y5dlmxpwzx8497wxvag8l1h-python3.14-pyvicare-2.69.0/lib/python3.14/site-packages/PyViCare/PyViCareUtils.py:160: DeprecationWarning: datetime.datetime.utcfromtimestamp() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.fromtimestamp(timestamp, datetime.UTC).
    limitResetDate = datetime.utcfromtimestamp(limitReset / 1000)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
2 snapshots failed. 363 snapshots passed. 62 snapshots unused.

Re-run pytest with --snapshot-update to delete unused snapshots.
=========================== short test summary info ============================
FAILED tests/components/vicare/test_binary_sensor.py::test_all_entities - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/vicare/test_init.py::test_device_via_device_links - assert None is not None
FAILED tests/components/vicare/test_init.py::test_device_via_device_missing_gateway - assert None is not None
FAILED tests/components/vicare/test_sensor.py::test_all_entities - AssertionError: assert [+ received] == [- snapshot]
================== 4 failed, 124 passed, 9 warnings in 5.31s ===================</pre>
