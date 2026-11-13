From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.logfire: 4.41.0 -> 6.3.0, rename to logfire-sdk, update consumers
Date: Fri, 13 Nov 2026 22:20:17 +0000
Message-ID: <585287.c6866339948@nixpkgs.nixlore.dev>
In-Reply-To: <585287@nixpkgs.nixlore.dev>
References: <585287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585287#issuecomment-6866339948
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261113222017._w5HxuwYXeHwqm4e0HPh0T6eeeTD6nNIVGzlFyn1gn4@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 585287`
Commit: `638a2a94c03b64be989032ecc04f41ca368ca4df`

---
### `x86_64-linux`

  ❌ 18 packages failed to build:

- garmindb
- garmin-grafana
- crewai
- mistral-vibe
- python313Packages.crewai
- python313Packages.garth
- python313Packages.garminconnect
- python313Packages.openai-agents
- python313Packages.withings-sync
- python313Packages.atopile
- python314Packages.atopile
- python314Packages.garminconnect
- python314Packages.garth
- atopile
- python313Packages.torchrl
- python314Packages.openai-agents
- python314Packages.withings-sync
- python314Packages.crewai

  ✅ 83 packages built:

- lean-lsp-mcp
- mcp-server-time
- agentsploit
- home-assistant-custom-components.ha_mcp_tools
- minimax-coding-plan-mcp
- mcp-server-git
- minimax-mcp
- pentestgpt
- pqc-scanner
- mcp-server-fetch
- python313Packages.bacpypes3
- python313Packages.claude-agent-sdk
- markitdown-mcp
- litellm
- python313Packages.codecarbon
- oterm
- python313Packages.dspy
- adscan
- python313Packages.llm-sandbox
- python313Packages.logfire-api
- python313Packages.logfire-sdk
- python313Packages.mcp
- python313Packages.mcpadapt
- python313Packages.mistralai
- python313Packages.kserve
- python313Packages.outlines
- python313Packages.docling-mcp
- python313Packages.docling-serve
- python313Packages.pqc-audit
- python313Packages.posthog
- python313Packages.pydantic-ai-slim
- python313Packages.pydantic-graph
- python313Packages.logfire
- python313Packages.ploomber-core
- python313Packages.jupysql-plugin
- python313Packages.pydantic-ai-harness
- python313Packages.openinference-instrumentation-claude-agent-sdk
- docling-serve
- python313Packages.pywiim
- python313Packages.jupysql
- python313Packages.vllm
- python313Packages.reptor
- python314Packages.claude-agent-sdk
- python314Packages.docling-mcp
- python314Packages.llm-sandbox
- python314Packages.logfire
- python314Packages.logfire-api
- python314Packages.logfire-sdk
- python314Packages.mcp
- python314Packages.bacpypes3
- python314Packages.mistralai
- python314Packages.mcpadapt
- python313Packages.pytorch-bench
- python314Packages.openinference-instrumentation-claude-agent-sdk
- python314Packages.pydantic-ai-harness
- python314Packages.pydantic-ai-slim
- python314Packages.pydantic-graph
- python314Packages.jupysql-plugin
- python314Packages.posthog
- python314Packages.pqc-audit
- python314Packages.reptor
- python314Packages.ploomber-core
- reptor
- python314Packages.docling-serve
- vllm
- seagoat
- tftui
- python314Packages.jupysql
- python314Packages.dspy
- python314Packages.pywiim
- python314Packages.codecarbon
- python314Packages.pytorch-bench
- aider-chat-with-bedrock
- aider-chat-with-playwright
- aider-chat
- aider-chat-with-browser
- lasuite-docs
- aider-chat-full
- aider-chat-with-help
- open-webui
- tests.home-assistant-components.mcp
- tests.home-assistant-components.mcp_server
- glitchtip

---

Error logs: `x86_64-linux`

crewai
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built crewai-1.15.18-py3-none-any.whl
Finished creating a wheel...
/build/source/lib/crewai/dist /build/source/lib/crewai
Unpacking to: unpacked/crewai-1.15.18...OK
Repacking wheel as ./crewai-1.15.18-py3-none-any.whl...OK
/build/source/lib/crewai
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for crewai-1.15.18-py3-none-any.whl
  - aiosqlite~=0.21.0 not satisfied by version 0.22.1</pre>

mistral-vibe
<pre>  -     [],
  -     [],
  -     [],
  -     [],
  -     [],
  -     [],
  -     [],
  -     [],
  -     [],
  -     [],
  -     [],
  -     [],
  -     [],
  -     [],
  -     [],
    ]
FAILED tests/e2e/test_programmatic_agent_socket.py::test_a_tool_server_without_a_sandbox_answers_the_models_calls[_look_up_then_finish]@subprocess_cli - subprocess.TimeoutExpired: Command &#x27;[&#x27;/nix/store/s0vnq73851y7dahz5znl41q4w9kwvvdw-mistral-vibe-3.1.0/bin/vibe&#x27;, &#x27;-p&#x27;, &#x27;Look up harness&#x27;, &#x27;--agent-socket&#x27;, &#x27;/tmp/vibe-sb-iyi5bylt/sandbox.sock&#x27;, &#x27;--output-dir&#x27;, &#x27;/build/pytest-of-nixbld/pytest-0/popen-gw1/test_a_tool_server_without_a_s0/out&#x27;]&#x27; timed out after 60 seconds
FAILED tests/e2e/test_programmatic_agent_socket.py::test_a_resumed_run_stops_at_its_own_deadline[_look_up_finish_then_look_up_again]@subprocess_cli - AssertionError: assert None == &#x27;21e304c5-948e-27ea-e5d3-d3e3d4c3a22e&#x27;
 +  where None = RunExport(outcome=&lt;RunOutcome.DEADLINE: &#x27;deadline&#x27;&gt;, stop_reason=None, error=None, session_id=None, usage=None, cost_usd=None, steps=None, config=None, warnings=None, schema_version=1, vibe_version=&#x27;3.1.0&#x27;, journal_dir=None, started_at=datetime.datetime(2026, 11, 13, 22, 13, 35, 283135, tzinfo=TzInfo(0)), ended_at=datetime.datetime(2026, 11, 13, 22, 13, 52, 489039, tzinfo=TzInfo(0)), limits=RunLimits(max_turns=None, max_price=None, max_tokens=None, time_limit_s=15.0), subagents=None, exit_code=3).session_id
=== 30 failed, 10777 passed, 53 skipped, 588 warnings in 1961.22s (0:32:41) ====</pre>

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
/build/garth-0.8.0/dist /build/garth-0.8.0
Unpacking to: unpacked/garth-0.8.0...OK
Repacking wheel as ./garth-0.8.0-py3-none-any.whl...OK
/build/garth-0.8.0
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for garth-0.8.0-py3-none-any.whl
  - logfire&lt;5.0,&gt;=2.11 not satisfied by version 5.5.0</pre>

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
/build/openai_agents-0.22.0/dist /build/openai_agents-0.22.0
Unpacking to: unpacked/openai_agents-0.22.0...OK
Repacking wheel as ./openai_agents-0.22.0-py3-none-any.whl...OK
/build/openai_agents-0.22.0
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for openai_agents-0.22.0-py3-none-any.whl
  - websockets&lt;17,&gt;=15.0 not satisfied by version 17.0.1</pre>

python313Packages.atopile
<pre>    ~~~~~~~~~~~~~^^^^^^^^^^^^^^^
  File &quot;/nix/store/jj6hf5nnb08a295zs892dayklspiy0ay-python3.13-scikit-build-core-1.0.2/lib/python3.13/site-packages/scikit_build_core/builder/builder.py&quot;, line 495, in build
    self.config.build(
    ~~~~~~~~~~~~~~~~~^
        build_args=build_args,
        ^^^^^^^^^^^^^^^^^^^^^^
    ...&lt;2 lines&gt;...
        build_type=build_type,
        ^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File &quot;/nix/store/jj6hf5nnb08a295zs892dayklspiy0ay-python3.13-scikit-build-core-1.0.2/lib/python3.13/site-packages/scikit_build_core/cmake.py&quot;, line 339, in build
    self._build(*local_args, *build_args)
    ~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/jj6hf5nnb08a295zs892dayklspiy0ay-python3.13-scikit-build-core-1.0.2/lib/python3.13/site-packages/scikit_build_core/cmake.py&quot;, line 350, in _build
    raise FailedLiveProcessError(msg) from None
scikit_build_core.errors.FailedLiveProcessError: CMake build failed

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python314Packages.atopile
<pre>    ~~~~~~~~~~~~~^^^^^^^^^^^^^^^
  File &quot;/nix/store/gyqvpvwvh3nv7a8i9yw96qfd563bxfw8-python3.14-scikit-build-core-1.0.2/lib/python3.14/site-packages/scikit_build_core/builder/builder.py&quot;, line 495, in build
    self.config.build(
    ~~~~~~~~~~~~~~~~~^
        build_args=build_args,
        ^^^^^^^^^^^^^^^^^^^^^^
    ...&lt;2 lines&gt;...
        build_type=build_type,
        ^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File &quot;/nix/store/gyqvpvwvh3nv7a8i9yw96qfd563bxfw8-python3.14-scikit-build-core-1.0.2/lib/python3.14/site-packages/scikit_build_core/cmake.py&quot;, line 339, in build
    self._build(*local_args, *build_args)
    ~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/gyqvpvwvh3nv7a8i9yw96qfd563bxfw8-python3.14-scikit-build-core-1.0.2/lib/python3.14/site-packages/scikit_build_core/cmake.py&quot;, line 350, in _build
    raise FailedLiveProcessError(msg) from None
scikit_build_core.errors.FailedLiveProcessError: CMake build failed

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.torchrl
<pre>XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[BurnInTransformConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[CatTensorsConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[CenterCropConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[CropConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[DTypeCastTransformConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[DeviceCastTransformConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[DiscreteActionProjectionConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[ExcludeTransformConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[FlattenObservationConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[FlattenTensorDictConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[HashConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[ImmutableDatasetWriterConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
FAILED test/rb/test_rb_core.py::TestReplayBufferExport::test_shared_buffer_blocks_producer_process - assert False
FAILED test/test_collectors.py::TestCollectorGeneric::test_multiprocess_shutdown_is_bounded_and_idempotent - assert False
FAILED test/libs/test_misc.py::TestRayEvalWorker::test_ray_eval_worker_basic - assert None is not None
FAILED test/envs/test_auto_reset.py::TestNonTensorEnv::test_parallel_large_non_tensor_does_not_deadlock - TimeoutError: ParallelEnv deadlocked while waiting for workers with large n...
FAILED test/test_inference_server.py::TestAsyncBatchedCollector::test_process_slot_worker_failure_with_active_stream[reset] - assert False
FAILED test/services/test_python_executor_service.py::TestPythonExecutorService::test_multiple_executions - ray.exceptions.GetTimeoutError: Get timed out: some object(s) not ready.
FAILED test/test_inference_server.py::TestRayTransport::test_ray_remote_actor - ray.exceptions.GetTimeoutError: Get timed out: some object(s) not ready.
= 7 failed, 25565 passed, 3511 skipped, 69 xfailed, 44397 warnings, 29 rerun in 2315.19s (0:38:35) =</pre>
