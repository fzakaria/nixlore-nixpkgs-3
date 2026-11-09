From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.logfire: 4.41.0 -> 6.3.0, rename to logfire-sdk, update consumers
Date: Mon, 09 Nov 2026 10:10:57 +0000
Message-ID: <585287.c6737437438@nixpkgs.nixlore.dev>
In-Reply-To: <585287@nixpkgs.nixlore.dev>
References: <585287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585287#issuecomment-6737437438
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261109101057.swLujV_tVpqEz98qKVf1Z-RAZhSGYbP8sIeQbW2yufQ@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 585287`
Commit: `fa7b2b892211e42775dff0c2f4d082a3955e0260`

---
### `aarch64-darwin`

  ❌ 51 packages failed to build:

- agentsploit
- garmindb
- lean-lsp-mcp
- litellm
- mcp-server-fetch
- mcp-server-git
- mcp-server-time
- minimax-coding-plan-mcp
- minimax-mcp
- mistral-vibe
- markitdown-mcp
- pentestgpt
- pqc-scanner
- python313Packages.bacpypes3
- python313Packages.claude-agent-sdk
- python313Packages.codecarbon
- python313Packages.docling-mcp
- python313Packages.dspy
- python313Packages.garminconnect
- python313Packages.garth
- python313Packages.llm-sandbox
- python313Packages.logfire
- python313Packages.logfire-sdk
- python313Packages.mcp
- python313Packages.mcpadapt
- python313Packages.mistralai
- python313Packages.openai-agents
- python313Packages.openinference-instrumentation-claude-agent-sdk
- open-webui
- python313Packages.outlines
- python313Packages.pytorch-bench
- python313Packages.reptor
- python313Packages.withings-sync
- python314Packages.bacpypes3
- python314Packages.claude-agent-sdk
- python314Packages.docling-mcp
- python314Packages.dspy
- python314Packages.garminconnect
- python314Packages.garth
- python314Packages.llm-sandbox
- python314Packages.mcp
- python314Packages.mcpadapt
- python314Packages.mistralai
- python314Packages.openai-agents
- python314Packages.openinference-instrumentation-claude-agent-sdk
- python314Packages.pqc-audit
- python313Packages.pqc-audit
- python314Packages.withings-sync
- python314Packages.reptor
- reptor
- seagoat

  ✅ 13 packages built:

- oterm
- python313Packages.logfire-api
- python313Packages.pydantic-ai-harness
- python313Packages.pydantic-ai-slim
- python313Packages.pydantic-graph
- python314Packages.codecarbon
- python314Packages.logfire
- python314Packages.logfire-api
- python314Packages.logfire-sdk
- python314Packages.pydantic-ai-harness
- python314Packages.pydantic-ai-slim
- python314Packages.pydantic-graph
- python314Packages.pytorch-bench

---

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
/nix/var/nix/builds/nix-76764-2343867109/garth-0.8.0/dist /nix/var/nix/builds/nix-76764-2343867109/garth-0.8.0
Unpacking to: unpacked/garth-0.8.0...OK
Repacking wheel as ./garth-0.8.0-py3-none-any.whl...OK
/nix/var/nix/builds/nix-76764-2343867109/garth-0.8.0
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for garth-0.8.0-py3-none-any.whl
  - logfire&lt;5.0,&gt;=2.11 not satisfied by version 5.5.0</pre>

python314Packages.mcp
<pre>endtime = 7240.632406125, orig_timeout = 20, stdout_seq = [], stderr_seq = []
skip_check_and_raise = False

    def _check_timeout(self, endtime, orig_timeout, stdout_seq, stderr_seq,
                       skip_check_and_raise=False):
        &quot;&quot;&quot;Convenience for checking if a timeout has expired.&quot;&quot;&quot;
        if endtime is None:
            return
        if skip_check_and_raise or _time() &gt; endtime:
&gt;           raise TimeoutExpired(
                    self.args, orig_timeout,
                    output=b&#x27;&#x27;.join(stdout_seq) if stdout_seq else None,
                    stderr=b&#x27;&#x27;.join(stderr_seq) if stderr_seq else None)
E           subprocess.TimeoutExpired: Command &#x27;[&#x27;/nix/store/3j0hvszcqcb2vwm5dz0xxfb06cx49k86-python3-3.14.10/bin/python3.14&#x27;, &#x27;-X&#x27;, &#x27;utf8&#x27;, &#x27;-c&#x27;, &#x27;import mcp; print(mcp.types.Tool.__name__)&#x27;]&#x27; timed out after 20 seconds

/nix/store/3j0hvszcqcb2vwm5dz0xxfb06cx49k86-python3-3.14.10/lib/python3.14/subprocess.py:1268: TimeoutExpired
=========================== short test summary info ============================
FAILED tests/interaction/transports/test_hosting_http_modern.py::test_modern_client_re_list_gives_up_after_100_pages_of_a_listing_that_never_ends - ExceptionGroup: unhandled errors in a TaskGroup (1 sub-exception)
FAILED tests/test_types.py::test_bare_import_mcp_binds_the_types_submodule - subprocess.TimeoutExpired: Command &#x27;[&#x27;/nix/store/3j0hvszcqcb2vwm5dz0xxfb06c...
======= 2 failed, 5901 passed, 9 skipped, 1 xfailed in 294.33s (0:04:54) =======</pre>
