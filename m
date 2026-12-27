From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.anthropic: fix build on Darwin
Date: Sun, 27 Dec 2026 04:25:47 +0000
Message-ID: <607860.c8111805667@nixpkgs.nixlore.dev>
In-Reply-To: <607860@nixpkgs.nixlore.dev>
References: <607860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607860#issuecomment-8111805667
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 607860`
Commit: `ffe32307837fa865095fd49f4b0dfffa2ec7d858`

---
### `aarch64-darwin`

  ❌ 31 packages failed to build:

- gpt-cli
- headroom
- aider-chat-with-playwright
- aider-chat-with-bedrock
- aider-chat
- litellm
- humanbound
- mcp-clickhouse
- mcp-nixos
- aider-chat-with-help
- aider-chat-with-browser
- aider-chat-full
- python314Packages.humanbound-firewall
- python314Packages.great-tables
- python314Packages.jupysql-plugin
- python314Packages.langchain-anthropic
- python314Packages.langchain-aws
- powerview
- pdf-mcp
- python314Packages.nemo-relay
- python314Packages.lida
- python314Packages.ploomber-core
- python314Packages.posthog
- python314Packages.shiny
- tftui
- oterm
- hindsight-api-slim
- python314Packages.jupysql
- vectorcode
- open-webui
- vimPlugins.vectorcode-nvim

  ✅ 8 packages built:

- agentsploit
- pentestgpt
- python314Packages.anthropic
- python314Packages.chatlas
- python314Packages.instructor
- python314Packages.llmx
- python314Packages.llm-anthropic
- python314Packages.outlines

---

gpt-cli
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Successfully managed to find version 0.4.3 in the output of the command /nix/store/wi04lyczb9jd1xkcl6i2522f43l4awhp-gpt-cli-0.4.3/bin/gpt --version
gpt-cli v0.4.3
Finished versionCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
No package metadata was found for gpt-cli
This usually means that the derivation&#x27;s pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
Use the normalized name for the derivation&#x27;s pname and its attribute name in python3Packages.
See https://packaging.python.org/en/latest/specifications/name-normalization/.</pre>

python314Packages.humanbound-firewall
<pre>        )
        assert result.returncode == 0, f&quot;import failed: {result.stderr}&quot;

        lines = {
            line.split(&quot;=&quot;, 1)[0]: line.split(&quot;=&quot;, 1)[1] for line in result.stdout.strip().splitlines()
        }
        elapsed_ms = float(lines[&quot;TIME&quot;])
        loaded = lines[&quot;LOADED&quot;]

&gt;       assert elapsed_ms &lt; COLD_IMPORT_BUDGET_MS, (
            f&quot;Cold import took {elapsed_ms:.1f} ms, budget is {COLD_IMPORT_BUDGET_MS} ms. &quot;
            &quot;Something heavy is being imported eagerly — check __init__.py.&quot;
        )
E       AssertionError: Cold import took 609.1 ms, budget is 500 ms. Something heavy is being imported eagerly — check __init__.py.
E       assert 609.1 &lt; 500

tests/test_import_time.py:54: AssertionError
=========================== short test summary info ============================
FAILED tests/test_import_time.py::test_cold_import_is_fast_and_minimal - AssertionError: Cold import took 609.1 ms, budget is 500 ms. Something heav...
================== 1 failed, 465 passed, 10 skipped in 45.22s ==================</pre>
