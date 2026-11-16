From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.logfire: 4.41.0 -> 6.3.0, rename to logfire-sdk, update consumers
Date: Mon, 16 Nov 2026 22:11:31 +0000
Message-ID: <585287.c6930922400@nixpkgs.nixlore.dev>
In-Reply-To: <585287@nixpkgs.nixlore.dev>
References: <585287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585287#issuecomment-6930922400
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261116221131.OpSGp5EYPp8zGSi_dRPQ80670TicO7VvEFyqRlTs8lo@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 585287`
Commit: `ac5abdedaf3137a94a37c7aad5e151edc6ffbc75`

---
### `aarch64-darwin`

  ❌ 27 packages failed to build:

- aider-chat
- aider-chat-with-bedrock
- aider-chat-with-browser
- aider-chat-with-help
- aider-chat-with-playwright
- garmindb
- aider-chat-full
- mistral-vibe
- python313Packages.docling-mcp
- python313Packages.garminconnect
- python313Packages.garth
- python313Packages.jupysql-plugin
- python313Packages.jupysql
- python313Packages.openai-agents
- python313Packages.ploomber-core
- python313Packages.posthog
- python313Packages.withings-sync
- python314Packages.garminconnect
- python314Packages.garth
- python314Packages.jupysql
- python314Packages.jupysql-plugin
- python314Packages.openai-agents
- python314Packages.ploomber-core
- python314Packages.posthog
- python314Packages.withings-sync
- seagoat
- tftui

  ✅ 56 packages built:

- agentsploit
- lean-lsp-mcp
- litellm
- mcp-server-fetch
- mcp-server-git
- mcp-server-time
- minimax-coding-plan-mcp
- minimax-mcp
- markitdown-mcp
- open-webui
- pentestgpt
- pqc-scanner
- oterm
- python313Packages.claude-agent-sdk
- python313Packages.bacpypes3
- python313Packages.codecarbon
- python313Packages.dspy
- python313Packages.llm-mistral
- python313Packages.llm-sandbox
- python313Packages.logfire
- python313Packages.logfire-api
- python313Packages.logfire-sdk
- python313Packages.mcp
- python313Packages.mcpadapt
- python313Packages.mistralai
- python313Packages.openinference-instrumentation-claude-agent-sdk
- python313Packages.llm-mcp-client
- python313Packages.pqc-audit
- python313Packages.pydantic-ai-harness
- python313Packages.pydantic-ai-slim
- python313Packages.pydantic-graph
- python313Packages.pytorch-bench
- python313Packages.reptor
- python314Packages.bacpypes3
- python314Packages.claude-agent-sdk
- python314Packages.codecarbon
- python314Packages.docling-mcp
- python314Packages.dspy
- python314Packages.llm-mcp-client
- python314Packages.llm-mistral
- python314Packages.llm-sandbox
- python314Packages.logfire
- python314Packages.logfire-api
- python314Packages.logfire-sdk
- python314Packages.mcp
- python314Packages.mcpadapt
- python314Packages.mistralai
- python314Packages.openinference-instrumentation-claude-agent-sdk
- python314Packages.pqc-audit
- python314Packages.pydantic-ai-harness
- python314Packages.pydantic-ai-slim
- python314Packages.pydantic-graph
- python314Packages.pytorch-bench
- python314Packages.reptor
- reptor
- python313Packages.outlines

---

Error logs: `aarch64-darwin`

mistral-vibe
<pre>
tests/core/agents/test_default_orchestrator.py::test_build_default_orchestrator_uses_standard_layer_priority
  /nix/var/nix/builds/nix-64194-1635689935/source/tests/core/agents/test_default_orchestrator.py:127: DeprecationWarning: Ignored by Unified execution; remove this setting from your config.
    assert orchestrator.config.displayed_workdir == &quot;patched&quot;

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
============================= slowest 10 durations =============================
36.36s call     tests/e2e/test_programmatic_agent_socket.py::test_a_socket_run_exports_what_a_host_run_exports[_read_then_answer]@subprocess_cli
35.46s call     tests/e2e/test_programmatic_agent_socket.py::test_a_skill_left_out_of_the_sandbox_is_a_warning_in_the_export[_answer]@subprocess_cli
27.50s call     tests/e2e/test_programmatic_agent_socket.py::test_a_command_the_server_stops_leaves_no_process_behind[_sleep_in_the_background_then_finish]@subprocess_cli
26.29s call     tests/e2e/test_programmatic_agent_socket.py::test_the_servers_instructions_reach_the_model_ahead_of_the_projects[_answer]@subprocess_cli
25.65s call     tests/e2e/test_programmatic_agent_socket.py::test_file_tools_follow_a_symlink_when_approvals_are_not_bypassed[_read_then_write_through_a_link]@subprocess_cli
23.86s call     tests/e2e/test_programmatic_agent_socket.py::test_a_command_the_server_times_out_is_a_timeout_the_model_reads[_sleep_then_finish]@subprocess_cli
22.78s call     tests/e2e/test_programmatic_agent_socket.py::test_a_helper_crash_is_a_tool_error_until_three_in_a_row[_run_five_commands_then_finish]@subprocess_cli
22.24s call     tests/e2e/test_programmatic_agent_socket.py::test_a_tool_call_runs_in_the_sandbox_not_the_host_directory[_write_a_marker_then_finish]@subprocess_cli
22.08s call     tests/e2e/test_programmatic_agent_socket.py::test_a_moved_working_directory_is_a_tool_error_not_a_failed_sandbox[_move_the_workspace_then_run_a_command]@subprocess_cli
21.14s call     tests/e2e/test_programmatic_agent_socket.py::test_three_helper_crashes_in_a_row_are_an_infrastructure_failure[_run_five_commands_then_finish]@subprocess_cli
=========================== short test summary info ============================
FAILED tests/app_server/backend_contract/test_turns.py::test_steering_adds_a_public_user_message_to_an_active_turn[session_api] - assert None is not None
==== 1 failed, 10808 passed, 42 skipped, 295 warnings in 558.75s (0:09:18) =====</pre>

python313Packages.garth
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built garth-0.8.0-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-64194-1635689901/garth-0.8.0/dist /nix/var/nix/builds/nix-64194-1635689901/garth-0.8.0
Unpacking to: unpacked/garth-0.8.0...OK
Repacking wheel as ./garth-0.8.0-py3-none-any.whl...OK
/nix/var/nix/builds/nix-64194-1635689901/garth-0.8.0
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for garth-0.8.0-py3-none-any.whl
  - logfire&lt;5.0,&gt;=2.11 not satisfied by version 5.6.0</pre>

python313Packages.openai-agents
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built openai_agents-0.22.0-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-64194-1635689947/openai_agents-0.22.0/dist /nix/var/nix/builds/nix-64194-1635689947/openai_agents-0.22.0
Unpacking to: unpacked/openai_agents-0.22.0...OK
Repacking wheel as ./openai_agents-0.22.0-py3-none-any.whl...OK
/nix/var/nix/builds/nix-64194-1635689947/openai_agents-0.22.0
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for openai_agents-0.22.0-py3-none-any.whl
  - websockets&lt;17,&gt;=15.0 not satisfied by version 17.0.1</pre>

python313Packages.posthog
<pre>  /nix/store/z66b8mq3fajnn36f1pspp7760xya4qkg-python3.13-pytest-bdd-7.1.2/lib/python3.13/site-packages/pytest_bdd/compat.py:28: PytestRemovedIn10Warning: Passing nodeid to _register_fixture is deprecated. Pass node instead for fixture scoping.
    request._fixturemanager._register_fixture(

posthog/test/test_utils_acceptance.py: 15 warnings
  /nix/store/vspbk2ky46m7gdwx2m9pk1swzkzh79an-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/fixtures.py:1986: PytestRemovedIn10Warning: Passing baseid to FixtureDef is deprecated. Pass node instead for fixture scoping.
    fixture_def = FixtureDef(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED posthog/test/test_client.py::TestClient::test_user_defined_flush_at - AssertionError: 4 != 2
= 1 failed, 4198 passed, 169 skipped, 118 deselected, 167 warnings in 335.47s (0:05:35) =
[PostHog] [FEATURE FLAGS] You have to specify a secret_key to use feature flags.
[PostHog] [FEATURE FLAGS] You have to specify a secret_key to use feature flags.
[PostHog] [FEATURE FLAGS] You have to specify a secret_key to use feature flags.
[PostHog] [FEATURE FLAGS] You have to specify a secret_key to use feature flags.
[PostHog] [FEATURE FLAGS] You have to specify a secret_key to use feature flags.
[PostHog] [FEATURE FLAGS] You have to specify a secret_key to use feature flags.
[PostHog] [FEATURE FLAGS] You have to specify a secret_key to use feature flags.
[PostHog] [FEATURE FLAGS] Error loading feature flags: The provided API key is invalid or has expired. Please check your API key and try again.. Please verify both your project_api_key and secret_key. More information: https://posthog.com/docs/api/overview
[PostHog] [FEATURE FLAGS] Error loading feature flags: The provided API key is invalid or has expired. Please check your API key and try again.. Please verify both your project_api_key and secret_key. More information: https://posthog.com/docs/api/overview</pre>

python314Packages.garth
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built garth-0.8.0-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-64194-1635689831/garth-0.8.0/dist /nix/var/nix/builds/nix-64194-1635689831/garth-0.8.0
Unpacking to: unpacked/garth-0.8.0...OK
Repacking wheel as ./garth-0.8.0-py3-none-any.whl...OK
/nix/var/nix/builds/nix-64194-1635689831/garth-0.8.0
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for garth-0.8.0-py3-none-any.whl
  - logfire&lt;5.0,&gt;=2.11 not satisfied by version 5.6.0</pre>

python314Packages.openai-agents
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built openai_agents-0.22.0-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-64194-1635689925/openai_agents-0.22.0/dist /nix/var/nix/builds/nix-64194-1635689925/openai_agents-0.22.0
Unpacking to: unpacked/openai_agents-0.22.0...OK
Repacking wheel as ./openai_agents-0.22.0-py3-none-any.whl...OK
/nix/var/nix/builds/nix-64194-1635689925/openai_agents-0.22.0
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for openai_agents-0.22.0-py3-none-any.whl
  - websockets&lt;17,&gt;=15.0 not satisfied by version 17.0.1</pre>

python314Packages.posthog
<pre>posthog/test/test_property_matching_version.py::test_in_flight_payload_keeps_matching_snapshot[payload-False-remove]
posthog/test/test_property_matching_version.py::test_in_flight_payload_keeps_matching_snapshot[payload-variant-replace]
posthog/test/test_property_matching_version.py::test_in_flight_payload_keeps_matching_snapshot[payload-variant-remove]
  /nix/var/nix/builds/nix-64194-1635689924/source/posthog/test/test_property_matching_version.py:322: DeprecationWarning: `get_feature_flag_payload` is deprecated and will be removed in a future major version. Use `posthog.evaluate_flags(distinct_id, ...)` and call `flags.get_flag_payload(key)` instead — this consolidates flag evaluation into a single `/flags` request per incoming request.
    payload = client.get_feature_flag_payload(

posthog/test/test_utils_acceptance.py: 15 warnings
  /nix/store/igld01z7hiid8zx0y6kskn4s9faaj91x-python3.14-pytest-bdd-7.1.2/lib/python3.14/site-packages/pytest_bdd/compat.py:28: PytestRemovedIn10Warning: Passing nodeid to _register_fixture is deprecated. Pass node instead for fixture scoping.
    request._fixturemanager._register_fixture(

posthog/test/test_utils_acceptance.py: 15 warnings
  /nix/store/lgwsfls1090kp585sjg98bpy8r9rx1kf-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/fixtures.py:1986: PytestRemovedIn10Warning: Passing baseid to FixtureDef is deprecated. Pass node instead for fixture scoping.
    fixture_def = FixtureDef(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED posthog/test/test_async_client.py::test_capture_from_worker_thread_wakes_loop_bound_queue - subprocess.TimeoutExpired: Command &#x27;[&#x27;/nix/store/3j0hvszcqcb2vwm5dz0xxfb06c...
FAILED posthog/test/test_client.py::TestClient::test_atexit_subprocess_does_not_drain_queued_backlog - subprocess.TimeoutExpired: Command &#x27;[&#x27;/nix/store/3j0hvszcqcb2vwm5dz0xxfb06c...
FAILED posthog/test/test_client.py::TestClient::test_user_defined_flush_at - AssertionError: 7 != 2
= 3 failed, 4196 passed, 169 skipped, 118 deselected, 176 warnings in 420.34s (0:07:00) =</pre>

seagoat
<pre>                             output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command &#x27;[&#x27;git&#x27;, &#x27;-C&#x27;, &#x27;/nix/var/nix/builds/nix-64194-1635689926/tmpjqlixgtr&#x27;, &#x27;rev-parse&#x27;, &#x27;HEAD&#x27;]&#x27; returned non-zero exit status 128.
=============================== warnings summary ===============================
../../../../../store/cv06xficpwpwxrnfifi1aqhx4fwg21rd-python3.14-chromadb-1.5.9/lib/python3.14/site-packages/chromadb/telemetry/opentelemetry/__init__.py:128
  /nix/store/cv06xficpwpwxrnfifi1aqhx4fwg21rd-python3.14-chromadb-1.5.9/lib/python3.14/site-packages/chromadb/telemetry/opentelemetry/__init__.py:128: DeprecationWarning: &#x27;asyncio.iscoroutinefunction&#x27; is deprecated and slated for removal in Python 3.16; use inspect.iscoroutinefunction() instead
    if asyncio.iscoroutinefunction(f):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
6 snapshots passed. 2 snapshots unused.

Re-run pytest with --snapshot-update to delete unused snapshots.
=========================== short test summary info ============================
FAILED tests/test_result_sorting.py::test_file_edits_influence_order - Failed: Timeout (&gt;15.0s) from pytest-timeout.
ERROR tests/test_server.py::test_status_endpoint_with_all_files_analyzed - TimeoutError: Timeout expired while waiting for condition.
ERROR tests/test_server.py::test_status_2 - TimeoutError: Timeout expired while waiting for condition.
ERROR tests/test_server.py::test_stop - TimeoutError: Timeout expired while waiting for condition.
ERROR tests/test_server.py::test_status_with_json_when_server_running - TimeoutError: Timeout expired while waiting for condition.
ERROR tests/test_server.py::test_server_status_not_running_if_process_does_not_exist - TimeoutError: Timeout expired while waiting for condition.
= 1 failed, 240 passed, 1 skipped, 58 deselected, 1 warning, 5 errors in 555.52s (0:09:15) =</pre>
