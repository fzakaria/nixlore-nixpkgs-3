From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] driftmusic: 1.7.0 -> 1.8.0
Date: Sun, 27 Dec 2026 12:26:05 +0000
Message-ID: <607686.c8120270729@nixpkgs.nixlore.dev>
In-Reply-To: <607686@nixpkgs.nixlore.dev>
References: <607686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607686#issuecomment-8120270729
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227122605.sk6LJg2hm4HtpK8GhAPY1cYTxAHvYlk8d6jAZEbFPBc@z>

```
failures:

---- app::tests::playlist_drill_in stdout ----

thread '<unnamed>' (2971) panicked at /build/driftmusic-1.8.0-vendor/source-registry-0/souvlaki-0.9.3/src/platform/mpris/zbus.rs:100:22:
called `Result::unwrap()` on an `Err` value: Connection(Os { code: 2, kind: NotFound, message: "No such file or directory" }, Address { guid: None, transport: Unix(Unix { path: File("/run/user/1000/bus") }) })
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

thread 'app::tests::playlist_drill_in' (2962) panicked at src/app/tests/mod.rs:143:5:
assertion failed: saved.contains("aaaaaaaaaaa") && !saved.contains("bbbbbbbbbbb")


failures:
    app::tests::playlist_drill_in

test result: FAILED. 176 passed; 1 failed; 3 ignored; 0 measured; 0 filtered out; finished in 0.21s
```
