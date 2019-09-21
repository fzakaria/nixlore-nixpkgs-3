From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmtime: 0.1.0 -> 20190521
Date: Sat, 21 Sep 2019 09:34:42 +0000
Message-ID: <62953.c533783681@nixpkgs.nixlore.dev>
In-Reply-To: <62953@nixpkgs.nixlore.dev>
References: <62953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62953#issuecomment-533783681
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found that this version regresses in how `wasmtime` handles trapping code. Before it said:
```
error while processing main module _out/issue36.wasm: Instantiation error: Trap occurred while invoking start function: wasm trap at 0x___:
```
and afterwards it said
```
thread 'main' panicked at 'already borrowed: BorrowMutError', src/libcore/result.rs:999:5
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace.
```

I guess I shouldn’t report this bug here, but maybe someone would mind bumping `wasmtime` to a newer version so that I can see if these problems disappear?

Also, the darwin build fails, but that is not a regression over the previous version bump here.
