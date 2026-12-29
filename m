From: "Kharacternyk" <Kharacternyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.modal: 1.6.2 -> 1.7.1
Date: Tue, 29 Dec 2026 22:18:19 +0000
Message-ID: <607750.c8201706074@nixpkgs.nixlore.dev>
In-Reply-To: <607750@nixpkgs.nixlore.dev>
References: <607750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607750#issuecomment-8201706074
X-GitHub-Login: Kharacternyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229221819.pnitcAVoe4TLMkLrxdR3OQBTpAjtZuDEvxnRByzyx90@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 607750`
Commit: `84cbb9a83991f245f10958252e54a47fdd38bb71`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- agentic-radar
- python314Packages.openai-agents

  ✅ 7 packages built:

- cartography
- modal
- python314Packages.connectrpc
- python314Packages.e2b
- python314Packages.e2b-code-interpreter
- python314Packages.modal
- python315Packages.connectrpc

---

python314Packages.openai-agents
<pre>tests/test_agent_runner_sync.py::test_run_sync_finalizes_async_generators
  /build/source/tests/test_agent_runner_sync.py:22: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(new_policy)

tests/test_agent_runner_sync.py::test_run_sync_reuses_existing_default_loop
tests/test_agent_runner_sync.py::test_run_sync_creates_default_loop_when_missing
tests/test_agent_runner_sync.py::test_run_sync_replaces_closed_default_loop
tests/test_agent_runner_sync.py::test_run_sync_errors_when_loop_already_running
tests/test_agent_runner_sync.py::test_run_sync_cancels_task_when_interrupted
tests/test_agent_runner_sync.py::test_run_sync_finalizes_async_generators
  /build/source/tests/test_agent_runner_sync.py:26: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(policy_before)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/models/test_openai_responses.py::test_stream_response_preserves_terminal_failure_when_http_close_fails[error] - assert 2 == 1
FAILED tests/models/test_openai_responses.py::test_stream_response_preserves_terminal_failure_when_http_close_fails[response.failed] - assert 2 == 1
FAILED tests/models/test_openai_responses.py::test_stream_response_preserves_terminal_failure_when_http_close_fails[response.incomplete] - assert 2 == 1
FAILED tests/models/test_openai_responses.py::test_stream_response_preserves_terminal_failure_when_http_close_fails[None] - assert 4 == 1
= 4 failed, 13064 passed, 135 skipped, 44 deselected, 23 warnings in 533.39s (0:08:53) =</pre>
