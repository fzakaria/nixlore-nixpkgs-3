From: "sjmackenzie" <sjmackenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Introducing mkRustCrate
Date: Wed, 13 Sep 2017 09:44:25 +0000
Message-ID: <24991.c329115908@nixpkgs.nixlore.dev>
In-Reply-To: <24991@nixpkgs.nixlore.dev>
References: <24991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24991#issuecomment-329115908
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@P-E-Meunier is there an associated change for `generate-nix-pkg` rust code? It would seem you've managed to run an executable that has a crate with `build-dependencies`. I'm *probably* getting similar issues as your `backtrace-sys` crate when running a binary that has the `libsqlite3-sys` crate.

namely:
```
thread '<unnamed>' panicked at 'cannot load: Error { repr: Custom(Custom { kind: Other, error: StringError("/nix/store/r471jgziyzl63sjmw3ghps1610isg0ya-rs_sqlite_get/lib/libagent.so: undefined symbol: sqlite3_bind_int64") }) }', /checkout/src/libcore/result.rs:906:4
```
