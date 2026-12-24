From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.{langchain,langgraph,langsmith}: update and fixes
Date: Thu, 24 Dec 2026 21:24:55 +0000
Message-ID: <606194.c8046779192@nixpkgs.nixlore.dev>
In-Reply-To: <606194@nixpkgs.nixlore.dev>
References: <606194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606194#issuecomment-8046779192
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224212455.Ns0jBo05P0aH140SuBHHOz7hyGMgO3CJHe_uv9opuWs@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 606194 --checkout commit`
Commit: `3de880d5cacddb4eef128ac48121cf918481a6f7`

---
### `aarch64-darwin`

  ❌ 42 packages failed to build:

- aider-chat
- aider-chat-with-bedrock
- aider-chat-with-help
- aider-chat-with-playwright
- headroom
- aider-chat-with-browser
- mlflow-server
- python314Packages.databricks-sdk
- python314Packages.great-tables
- python314Packages.jupysql
- python314Packages.jupysql-plugin
- python314Packages.langchain-anthropic
- python314Packages.langchain-aws
- python314Packages.langchain-chroma
- python314Packages.langchain-classic
- python314Packages.langchain-community
- python314Packages.langchain-deepseek
- aider-chat-full
- python314Packages.langchain-huggingface
- python314Packages.langchain-mongodb
- python314Packages.langchain-openai
- python314Packages.langchain-sail
- python314Packages.langchain-xai
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-checkpoint-postgres
- python314Packages.langgraph-store-mongodb
- python314Packages.langchain-fireworks
- python314Packages.mlflow-skinny
- python314Packages.mlflow-tracing
- python314Packages.mlflow
- python314Packages.mmcv
- python314Packages.nemo-relay
- python314Packages.ploomber-core
- python314Packages.posthog
- python314Packages.sagemaker-mlflow
- python314Packages.shiny
- python314Packages.mmengine
- tftui
- python314Packages.daft
- humanbound
- vectorcode
- vimPlugins.vectorcode-nvim

  ✅ 21 packages built:

- langgraph-cli (python314Packages.langgraph-cli)
- python314Packages.langchain
- python314Packages.langchain-azure-dynamic-sessions
- python314Packages.langchain-core
- python314Packages.langchain-google-genai
- python314Packages.langchain-groq
- python314Packages.langchain-mistralai
- python314Packages.langchain-ollama
- python314Packages.langchain-perplexity
- python314Packages.langchain-protocol
- python314Packages.langchain-tests
- python314Packages.langchain-text-splitters
- python314Packages.langgraph
- python314Packages.langgraph-checkpoint
- python314Packages.langgraph-checkpoint-sqlite
- python314Packages.langgraph-prebuilt
- python314Packages.langgraph-runtime-inmem
- python314Packages.langgraph-sdk
- python314Packages.langsmith
- python314Packages.sphinx-llm
- python315Packages.langchain-protocol

---

python314Packages.langchain-openai
<pre>------------------------------------------------------------------------------------ benchmark: 3 tests ------------------------------------------------------------------------------------
Name (time in ms)          Min                 Max                Mean             StdDev              Median                IQR            Outliers       OPS            Rounds  Iterations
--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
test_init_time          2.4633 (1.0)        5.6272 (1.0)        3.7695 (1.0)       0.4837 (1.0)        3.7047 (1.03)      0.6254 (1.36)         47;3  265.2837 (1.0)         193           1
test_init_time          3.1082 (1.26)      88.2322 (15.68)      4.0503 (1.07)      5.4958 (11.36)      3.5968 (1.0)       0.4612 (1.0)          1;13  246.8978 (0.93)        238           1
test_init_time        247.2964 (100.39)   296.9565 (52.77)    268.5567 (71.24)    18.0404 (37.30)    266.0296 (73.96)    17.8489 (38.70)         2;0    3.7236 (0.01)          5           1
--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

Legend:
  Outliers: 1 Standard Deviation from Mean; 1.5 IQR (InterQuartile Range) from 1st Quartile and 3rd Quartile.
  OPS: Operations Per Second, computed as 1 / Mean
============================= slowest 5 durations ==============================
1.90s call     tests/unit_tests/chat_models/test_azure_standard.py::TestOpenAIStandard::test_init_time
1.28s call     tests/unit_tests/test_token_counts.py::test_openai_get_num_tokens[ada]
0.97s call     tests/unit_tests/chat_models/test_base_standard.py::TestOpenAIStandard::test_init_time
0.74s call     tests/unit_tests/chat_models/test_responses_standard.py::TestOpenAIResponses::test_init_time
0.57s call     tests/unit_tests/chat_models/test_stream_chunk_timeout.py::test_stream_sync_not_wrapped_by_chunk_timeout
=========================== short test summary info ============================
FAILED tests/unit_tests/chat_models/test_base.py::test_openai_client_caching - TypeError: Invalid timeout: expected a number, `None`, a tuple or `httpx2.T...
= 1 failed, 1026 passed, 1 skipped, 27 deselected, 5 xpassed, 9 warnings in 15.22s =</pre>
