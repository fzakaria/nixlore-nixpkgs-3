From: "j0hax" <j0hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-tuwunel: 2.1.0 -> 2.1.1
Date: Wed, 16 Dec 2026 19:11:49 +0000
Message-ID: <603276.c7782561745@nixpkgs.nixlore.dev>
In-Reply-To: <603276@nixpkgs.nixlore.dev>
References: <603276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603276#issuecomment-7782561745
X-GitHub-Login: j0hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 603276`
Commit: `5abda07b0b0ab602fc3786cad8324c2e506e9f5c`

---
### `aarch64-linux`

  ❌ 1 package failed to build:

- matrix-tuwunel

---

matrix-tuwunel
<pre>test tests::txn_record_truncated ... ok
test tests::txn_record_unrecognized ... ok
test tests::txn::fallible_transaction_barriers ... ok
test tests::txn_insert_raw_preserves_bytes ... ok
test tests::txn::read::reads_through_queued_operations ... FAILED

failures:

---- tests::txn::read::reads_through_queued_operations stdout ----

thread &#x27;tests::txn::read::reads_through_queued_operations&#x27; (29278) panicked at src/database/tests/txn/read.rs:668:5:
the flushed rows did not send the seek to the pool: Some(Ok(Some([112, 49])))

failures:
    tests::txn::read::reads_through_queued_operations

test result: FAILED. 95 passed; 1 failed; 2 ignored; 0 measured; 0 filtered out; finished in 1.63s

error: test failed, to rerun pass `-p tuwunel_database --lib`</pre>
