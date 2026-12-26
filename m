From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circus: fix build
Date: Sat, 26 Dec 2026 22:51:32 +0000
Message-ID: <607744.c8105441442@nixpkgs.nixlore.dev>
In-Reply-To: <607744@nixpkgs.nixlore.dev>
References: <607744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607744#issuecomment-8105441442
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 607744`
Commit: `e24343bb31d0632242de30a78976d5722ea99d1c`

---
### `x86_64-linux`

  ⏩ 2 packages marked as broken and skipped:

- openllm
- python314Packages.bentoml

  ✅ 1 package built:

- circus (python314Packages.circus)

---
### `aarch64-linux`

  ⏩ 2 packages marked as broken and skipped:

- openllm
- python314Packages.bentoml

  ❌ 1 package failed to build:

- circus (python314Packages.circus)

---
### `aarch64-darwin`

  ⏩ 2 packages marked as broken and skipped:

- openllm
- python314Packages.bentoml

  ❌ 1 package failed to build:

- circus (python314Packages.circus)

---

circus
<pre>tests/test_plugin_statsd.py: 1 warning
tests/test_plugin_watchdog.py: 2 warnings
tests/test_process.py: 5 warnings
tests/test_reloadconfig.py: 13 warnings
tests/test_runner.py: 1 warning
tests/test_stdin_socket.py: 2 warnings
tests/test_stream.py: 5 warnings
tests/test_umask.py: 3 warnings
tests/test_watcher.py: 35 warnings
  /nix/store/35kxmhn1pzfdj3qln3fnvycbmj428q3m-python3.14-tornado-6.6.1/lib/python3.14/site-packages/tornado/testing.py:157: DeprecationWarning: get_new_ioloop is deprecated
    warnings.warn(&quot;get_new_ioloop is deprecated&quot;, DeprecationWarning)

tests/test_stats_collector.py::TestCollector::test_socketstats
  /build/source/tests/test_stats_collector.py:75: DeprecationWarning: make_current is deprecated; start the event loop first
    self.loop.make_current()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_arbiter.py::TestTrainer::test_plugins - tests.support.TimeoutException: Timeout polling &quot;/build/tmp6o_o7191&quot; for &quot;t...
= 1 failed, 260 passed, 3 skipped, 12 deselected, 147 warnings in 74.59s (0:01:14) =</pre>

---

circus
<pre>tests/test_plugin_watchdog.py: 2 warnings
tests/test_process.py: 5 warnings
tests/test_reloadconfig.py: 13 warnings
tests/test_runner.py: 1 warning
tests/test_stdin_socket.py: 2 warnings
tests/test_stream.py: 5 warnings
tests/test_umask.py: 3 warnings
tests/test_watcher.py: 35 warnings
  /nix/store/5ghg6m39r23ckr8wz752srjpk6sq14i2-python3.14-tornado-6.6.1/lib/python3.14/site-packages/tornado/testing.py:157: DeprecationWarning: get_new_ioloop is deprecated
    warnings.warn(&quot;get_new_ioloop is deprecated&quot;, DeprecationWarning)

tests/test_stats_collector.py::TestCollector::test_socketstats
  /nix/var/nix/builds/nix-167-340215764/source/tests/test_stats_collector.py:75: DeprecationWarning: make_current is deprecated; start the event loop first
    self.loop.make_current()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_arbiter.py::TestTrainer::test_reload_wid_1_worker - tests.support.TimeoutException: Timeout polling &quot;/nix/var/nix/builds/nix-16...
FAILED tests/test_plugin_statsd.py::TestFullStats::test_full_stats - tests.support.TimeoutException: Timeout polling &quot;/nix/var/nix/builds/nix-16...
==== 2 failed, 259 passed, 3 skipped, 12 deselected, 147 warnings in 37.95s ====</pre>
