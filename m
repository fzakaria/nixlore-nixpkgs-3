From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.{langchain,langgraph,langsmith}: update and fixes
Date: Thu, 24 Dec 2026 21:27:29 +0000
Message-ID: <606194.c8046836111@nixpkgs.nixlore.dev>
In-Reply-To: <606194@nixpkgs.nixlore.dev>
References: <606194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606194#issuecomment-8046836111
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224212729.Z2PCupOpcd_hzHZcOsrzyA_-uu9wJ_ELA-ckS8vtCnI@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 606194`
Commit: `3de880d5cacddb4eef128ac48121cf918481a6f7`

---
### `x86_64-linux`

  ❌ 36 packages failed to build:

- mlflow-server
- python314Packages.databricks-sdk
- headroom
- python314Packages.daft
- python314Packages.langchain-aws
- python314Packages.langchain-chroma
- python314Packages.langchain-classic
- python314Packages.langchain-community
- python314Packages.langchain-deepseek
- python314Packages.langchain-fireworks
- python314Packages.langchain-openai
- python314Packages.langchain-sail
- python314Packages.langchain-xai
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-store-mongodb
- python314Packages.langchain-mongodb
- python314Packages.mlflow-skinny
- python314Packages.mlflow-tracing
- adscan
- python314Packages.mlflow
- python314Packages.mmcv
- python314Packages.sagemaker-mlflow
- tftui
- python314Packages.jupysql
- python314Packages.great-tables
- python314Packages.mmengine
- aider-chat-with-bedrock
- aider-chat-with-playwright
- lasuite-drive
- aider-chat-with-browser
- lasuite-docs
- python314Packages.shiny
- aider-chat-with-help
- vectorcode
- aider-chat-full
- vimPlugins.vectorcode-nvim

  ✅ 32 packages built:

- langgraph-cli (python314Packages.langgraph-cli)
- gnome-frog
- python314Packages.langchain
- python314Packages.langchain-anthropic
- python314Packages.langchain-azure-dynamic-sessions
- python314Packages.langchain-core
- humanbound
- python314Packages.jupysql-plugin
- python314Packages.langchain-groq
- python314Packages.langchain-huggingface
- python314Packages.langchain-mistralai
- python314Packages.langchain-ollama
- python314Packages.langchain-perplexity
- python314Packages.langchain-protocol
- python314Packages.langchain-tests
- python314Packages.langchain-text-splitters
- python314Packages.langgraph
- python314Packages.langgraph-checkpoint
- python314Packages.langgraph-checkpoint-postgres
- python314Packages.langgraph-checkpoint-sqlite
- python314Packages.langgraph-prebuilt
- python314Packages.langgraph-runtime-inmem
- python314Packages.langgraph-sdk
- python314Packages.langsmith
- python314Packages.nemo-relay
- python314Packages.posthog
- python314Packages.ploomber-core
- python314Packages.sphinx-llm
- python314Packages.langchain-google-genai
- python315Packages.langchain-protocol
- aider-chat
- lasuite-meet

---

Error logs: `x86_64-linux`

headroom
<pre>headroom, version 0.46.0
Finished versionCheckPhase
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: headroom
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
No package metadata was found for headroom
This usually means that the derivation&#x27;s pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
Use the normalized name for the derivation&#x27;s pname and its attribute name in python3Packages.
See https://packaging.python.org/en/latest/specifications/name-normalization/.</pre>

python314Packages.langchain-openai
<pre>------------------------------------------------------------------------------------ benchmark: 3 tests -----------------------------------------------------------------------------------
Name (time in ms)         Min                 Max                Mean             StdDev              Median                IQR            Outliers       OPS            Rounds  Iterations
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
test_init_time         1.1419 (1.0)        1.9316 (1.0)        1.2288 (1.0)       0.0820 (1.0)        1.1796 (1.0)       0.1580 (1.0)         255;1  813.8312 (1.0)         778           1
test_init_time         1.1760 (1.03)      81.3794 (42.13)      1.3601 (1.11)      2.8870 (35.22)      1.2029 (1.02)      0.1659 (1.05)          1;3  735.2584 (0.90)        771           1
test_init_time        98.8100 (86.53)    127.6857 (66.10)    108.9477 (88.67)    12.0196 (146.62)   100.9911 (85.61)    21.8144 (138.06)        3;0    9.1787 (0.01)         10           1
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

Legend:
  Outliers: 1 Standard Deviation from Mean; 1.5 IQR (InterQuartile Range) from 1st Quartile and 3rd Quartile.
  OPS: Operations Per Second, computed as 1 / Mean
============================= slowest 5 durations ==============================
1.32s call     tests/unit_tests/chat_models/test_azure_standard.py::TestOpenAIStandard::test_init_time
1.05s call     tests/unit_tests/chat_models/test_base_standard.py::TestOpenAIStandard::test_init_time
0.96s call     tests/unit_tests/chat_models/test_responses_standard.py::TestOpenAIResponses::test_init_time
0.30s call     tests/unit_tests/chat_models/test_stream_chunk_timeout.py::test_stream_sync_not_wrapped_by_chunk_timeout
0.25s call     tests/unit_tests/chat_models/test_stream_chunk_timeout.py::test_astream_stream_open_timeout_includes_sdk_backoff[None]
=========================== short test summary info ============================
FAILED tests/unit_tests/chat_models/test_base.py::test_openai_client_caching - TypeError: Invalid timeout: expected a number, `None`, a tuple or `httpx2.T...
= 1 failed, 1027 passed, 27 deselected, 4 xfailed, 1 xpassed, 9 warnings in 8.99s =</pre>

tftui
<pre>Rewriting #! /nix/store/q76h188d5hfmxkqxkavljz0vl482sq7p-bash-5.3p20/bin/bash -e to #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: tftui
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
The &#x27;tftui&#x27; derivation has version &#x27;0.13.5&#x27; but .dist-info/METADATA specifies version &#x27;0.13.4&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

python314Packages.jupysql
<pre>
src/tests/test_util.py::test_no_errors_with_stored_query[boxplot]
  /nix/store/g19pj24xlmav2ajng23dph81bi3c26h3-python3.14-jupysql-0.11.1/lib/python3.14/site-packages/sql/plot.py:240: MatplotlibDeprecationWarning: vert: bool was deprecated in Matplotlib 3.11 and will be removed in 3.13. Use orientation: {&#x27;vertical&#x27;, &#x27;horizontal&#x27;} instead.
    ax.bxp(stats, vert=vert)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED src/tests/test_connection.py::test_password_isnt_displayed - IPython.core.error.UsageError: No module named &#x27;psycopg&#x27;
FAILED src/tests/test_connection.py::test_connection_name - IPython.core.error.UsageError: No module named &#x27;psycopg&#x27;
FAILED src/tests/test_connection.py::test_error_when_missing_driver[postgresql://-psycopg2-psycopg2] - assert &#x27;run this in your notebook: %pip install psycopg2&#x27; in &quot;No module nam...
FAILED src/tests/test_connection.py::test_properties - IPython.core.error.UsageError: No module named &#x27;psycopg&#x27;
FAILED src/tests/test_connection.py::test_password_in_feedback_when_connecting_to_new_connection[None-postgresql://user:***@somedomain.com/db] - IPython.core.error.UsageError: No module named &#x27;psycopg&#x27;
FAILED src/tests/test_connection.py::test_password_in_feedback_when_connecting_to_new_connection[alias-alias] - IPython.core.error.UsageError: No module named &#x27;psycopg&#x27;
FAILED src/tests/test_connection.py::test_password_in_feedback_when_connecting_and_switching_connection[None-postgresql://user:***@somedomain.com/db] - IPython.core.error.UsageError: No module named &#x27;psycopg&#x27;
FAILED src/tests/test_connection.py::test_password_in_feedback_when_connecting_and_switching_connection[alias-alias] - IPython.core.error.UsageError: No module named &#x27;psycopg&#x27;
===== 8 failed, 617 passed, 20 deselected, 5 xfailed, 7 warnings in 8.47s ======
Closing duckdb://
Closing sqlite://
Closing DuckDBPyConnection
Closing Connection</pre>

aider-chat-with-bedrock
<pre>Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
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
No package metadata was found for aider-chat-bedrock
This usually means that the derivation&#x27;s pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
Use the normalized name for the derivation&#x27;s pname and its attribute name in python3Packages.
See https://packaging.python.org/en/latest/specifications/name-normalization/.</pre>

aider-chat-with-playwright
<pre>Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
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
No package metadata was found for aider-chat-playwright
This usually means that the derivation&#x27;s pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
Use the normalized name for the derivation&#x27;s pname and its attribute name in python3Packages.
See https://packaging.python.org/en/latest/specifications/name-normalization/.</pre>

aider-chat-with-browser
<pre>Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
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
No package metadata was found for aider-chat-browser
This usually means that the derivation&#x27;s pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
Use the normalized name for the derivation&#x27;s pname and its attribute name in python3Packages.
See https://packaging.python.org/en/latest/specifications/name-normalization/.</pre>

lasuite-docs
<pre>wrapping `/nix/store/ch1sarx16gsppk7k99z3hxcjhrmcfm6p-lasuite-docs-6.2.0/bin/.manage.py&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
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
No package metadata was found for lasuite-docs
This usually means that the derivation&#x27;s pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
Use the normalized name for the derivation&#x27;s pname and its attribute name in python3Packages.
See https://packaging.python.org/en/latest/specifications/name-normalization/.</pre>

python314Packages.shiny
<pre>                f&quot;reactive.calc {kind} event limited_event&quot;,
                &quot;reactive.effect reader&quot;,
            ]
        )
E       AssertionError: assert [&#x27;reactive.ca...ffect reader&#x27;] == [&#x27;reactive.ca...ffect reader&#x27;]
E
E         At index 2 diff: &#x27;reactive.effect my_effect&#x27; != &#x27;reactive.effect reader&#x27;
E         Left contains one more item: &#x27;reactive.effect reader&#x27;
E         Use -v to get more diff

tests/pytest/test_ratelimit.py:495: AssertionError
============================= slowest 6 durations ==============================

(6 durations &lt; 5s hidden.)
=========================== short test summary info ============================
FAILED tests/pytest/test_ratelimit.py::test_otel_only_the_users_reactives_record_spans[throttle] - AssertionError: assert [&#x27;reactive.ca...ffect reader&#x27;] == [&#x27;reactive.ca...ff...
ERROR tests/pytest/test_json.py - ImportError while importing test module &#x27;/build/source/tests/pytest/test_js...
ERROR tests/pytest/test_shinysession.py - ImportError while importing test module &#x27;/build/source/tests/pytest/test_sh...
ERROR tests/pytest/test_test_mode.py - ImportError while importing test module &#x27;/build/source/tests/pytest/test_te...
============ 1 failed, 1590 passed, 11 skipped, 3 errors in 12.33s =============</pre>

aider-chat-with-help
<pre>Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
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
No package metadata was found for aider-chat-help
This usually means that the derivation&#x27;s pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
Use the normalized name for the derivation&#x27;s pname and its attribute name in python3Packages.
See https://packaging.python.org/en/latest/specifications/name-normalization/.</pre>

aider-chat-full
<pre>Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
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
No package metadata was found for aider-chat-playwright-browser-help-bedrock
This usually means that the derivation&#x27;s pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
Use the normalized name for the derivation&#x27;s pname and its attribute name in python3Packages.
See https://packaging.python.org/en/latest/specifications/name-normalization/.</pre>
