From: "ETCaton" <ETCaton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gfxstream: fix build on Darwin
Date: Sat, 26 Dec 2026 19:56:36 +0000
Message-ID: <607718.c8101931262@nixpkgs.nixlore.dev>
In-Reply-To: <607718@nixpkgs.nixlore.dev>
References: <607718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607718#issuecomment-8101931262
X-GitHub-Login: ETCaton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 607718`
Commit: `4e7604256f346c5a5a8e9f95880cb50ddf7b5226`

---
### `aarch64-darwin`

  ❌ 2 packages failed to build:

- snouty
- ramalama

  ✅ 12 packages built:

- ansible-builder (python314Packages.ansible-builder)
- gfxstream
- krunkit
- libkrun-efi
- out-of-tree
- podman
- podman-desktop
- colima
- python315Packages.ansible-builder
- rutabaga_gfx
- sh4d0wup
- ansible-navigator

---

snouty
<pre>    stderr:
    creating entry with service snouty, user _default_
    Cannot collect credentials unless running in a TTY. Please provide credentials via environment variables or rerun `snouty login` in an interactive session
    initializing API client for http://127.0.0.1:61512
    http: GET /api/v0/registry
    starting new connection &#x27;Some(&quot;127.0.0.1&quot;)&#x27;
    Error: timed out loading the registry configuration from http://127.0.0.1:61512; nothing was saved

    Suggestion: check your network connection, and the base_url and https_proxy settings

    stdout:

    Location: tests/spec.rs:1222

------------
     Summary [  70.213s] 50/1086 tests run: 48 passed, 2 failed, 0 skipped
        FAIL [  12.193s] snouty api::tests::a_token_that_expires_during_a_rate_limit_wait_is_refreshed_after_its_403
        FAIL [  67.943s] snouty::spec spec_tests
warning: 1036/1086 tests were not run due to test failure (run with --no-fail-fast to run all tests, or run with --max-fail)
error: test run failed</pre>
