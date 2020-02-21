From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imag: init at 0.10.0
Date: Fri, 21 Feb 2020 13:54:29 +0000
Message-ID: <77362.r362620808@nixpkgs.nixlore.dev>
In-Reply-To: <77362@nixpkgs.nixlore.dev>
References: <77362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77362#pullrequestreview-362620808
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As you know, tests are currently failing, and as a result, derivation doesn't build:

```
running 6 tests
test tests::test_link_modificates ... ok
test tests::test_linking_links ... ok
test tests::test_linking_links_unlinking_removes_links ... FAILED
test tests::test_multilinking ... ok
test tests::test_linking_more_than_two ... ok
test tests::test_linking_and_unlinking_more_than_two ... FAILED

failures:

---- tests::test_linking_links_unlinking_removes_links stdout ----
thread 'tests::test_linking_links_unlinking_removes_links' panicked at 'assertion failed: `(left == right)`
  left: `Array([String("test2")])`,
 right: `Array([])`', bin/core/imag-link/src/lib.rs:520:9
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace.

---- tests::test_linking_and_unlinking_more_than_two stdout ----
thread 'tests::test_linking_and_unlinking_more_than_two' panicked at 'assertion failed: `(left == right)`
  left: `Array([String("test2"), String("test3")])`,
 right: `Array([])`', bin/core/imag-link/src/lib.rs:560:9


failures:
    tests::test_linking_and_unlinking_more_than_two
    tests::test_linking_links_unlinking_removes_links
```

If those tests are supposed to fail, consider [skipping them](https://github.com/NixOS/nixpkgs/commit/e74db0330f640a9b80b73885af8dfc266f50a2d3#diff-131c1a80e3a7bb7c25b5dc7087502727R19-R24).
