From: "Mr-Stoneman" <Mr-Stoneman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zapp: 1.0.2 -> 1.2.1
Date: Sat, 26 Dec 2026 12:47:59 +0000
Message-ID: <606243.c8093350368@nixpkgs.nixlore.dev>
In-Reply-To: <606243@nixpkgs.nixlore.dev>
References: <606243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606243#issuecomment-8093350368
X-GitHub-Login: Mr-Stoneman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226124759.h7wLSOEEzy-M8o8EqJLLtdjnIs_0-5Sz3JYDoBw73aI@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 606243`
Commit: `0023f2335b65ba9716f5feb319e5a1db390eabc9`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- zapp

---

zapp
<pre>
---- tests::latest_resolves_against_the_given_base stdout ----

thread &#x27;tests::latest_resolves_against_the_given_base&#x27; (6190) panicked at zapp-oryx/src/lib.rs:296:75:
called `Result::unwrap()` on an `Err` value: Network(reqwest::Error { kind: Builder, source: General(&quot;No CA certificates were loaded from the system&quot;) })

---- tests::a_note_is_read_from_the_given_base stdout ----

thread &#x27;tests::a_note_is_read_from_the_given_base&#x27; (6188) panicked at /build/zapp-1.2.1-vendor/source-registry-0/reqwest-0.13.2/src/blocking/client.rs:1218:38:
Client::new(): reqwest::Error { kind: Builder, source: General(&quot;No CA certificates were loaded from the system&quot;) }

failures:
    tests::a_404_is_not_found
    tests::a_note_is_read_from_the_given_base
    tests::latest_resolves_against_the_given_base

test result: FAILED. 11 passed; 3 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

error: test failed, to rerun pass `-p zapp-oryx --lib`</pre>
