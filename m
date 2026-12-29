From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] watchexec: 2.5.1 -> 2.10.0
Date: Tue, 29 Dec 2026 21:49:52 +0000
Message-ID: <594731.c8200992347@nixpkgs.nixlore.dev>
In-Reply-To: <594731@nixpkgs.nixlore.dev>
References: <594731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594731#issuecomment-8200992347
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229214952.9t7PxxTYMPO8FT0fJzviT1ddSjXeSi1wnFdbaj2kIgM@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 594731`
Commit: `510208758ba43b1b41478cafb43257dde96f0cd8`

---
### `aarch64-darwin`

  ❌ 2 packages failed to build:

- watchexec
- devmode

---

watchexec
<pre>
---- sources::fs::tests::initial_paths_are_reported_once_before_readiness stdout ----

thread &#x27;sources::fs::tests::initial_paths_are_reported_once_before_readiness&#x27; (1528850) panicked at crates/lib/src/sources/fs.rs:1535:26:
first reconciliation should finish: Elapsed(())

---- sources::fs::tests::initial_snapshot_precedes_prequeued_ordinary_delivery stdout ----

thread &#x27;sources::fs::tests::initial_snapshot_precedes_prequeued_ordinary_delivery&#x27; (1528851) panicked at crates/lib/src/sources/fs.rs:1484:26:
ordinary delivery should follow initial reconciliation: Elapsed(())

failures:
    sources::fs::backend::tests::native_batch_watches_the_paths_around_a_missing_one
    sources::fs::tests::initial_paths_are_reported_once_before_readiness
    sources::fs::tests::initial_snapshot_precedes_prequeued_ordinary_delivery

test result: FAILED. 123 passed; 3 failed; 0 ignored; 0 measured; 0 filtered out; finished in 5.02s

error: test failed, to rerun pass `-p watchexec --lib`</pre>

Only 3 tests fail. They can just be disabled on Darwin.
