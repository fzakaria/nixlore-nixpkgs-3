From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autosuspend: 11.3.0 -> 11.4.0
Date: Mon, 28 Dec 2026 16:30:07 +0000
Message-ID: <608556.c8156926836@nixpkgs.nixlore.dev>
In-Reply-To: <608556@nixpkgs.nixlore.dev>
References: <608556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608556#issuecomment-8156926836
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 608556 --additional-package autosuspend.tests`
Commit: `4ffec25905010eb0bd51cf382a2d1e71d89ecba2`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- autosuspend
- autosuspend.tests.autosuspend

---

autosuspend
<pre>    from croniter import CroniterError, croniter
E   ModuleNotFoundError: No module named &#x27;croniter&#x27;
=============================== warnings summary ===============================
tests/test_checks_json.py:27
  /build/source/tests/test_checks_json.py:27: PytestWarning: fixture &#x27;json_get_mock&#x27; is wrapped by @staticmethod above @pytest.fixture; place @pytest.fixture above @staticmethod
    @staticmethod

tests/test_checks_linux.py:360
  /build/source/tests/test_checks_linux.py:360: PytestWarning: fixture &#x27;serve_data_url&#x27; is wrapped by @staticmethod above @pytest.fixture; place @pytest.fixture above @staticmethod
    @staticmethod

tests/test_checks_systemd.py:28
  /build/source/tests/test_checks_systemd.py:28: PytestWarning: fixture &#x27;next_timer_executions&#x27; is wrapped by @staticmethod above @pytest.fixture; place @pytest.fixture above @staticmethod
    @staticmethod

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_checks_cron.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
================= 19 deselected, 3 warnings, 1 error in 0.58s ==================</pre>
