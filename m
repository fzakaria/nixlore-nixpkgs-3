From: "exi" <exi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: enable codegen units and parallel building
Date: Thu, 12 Jan 2017 22:35:12 +0000
Message-ID: <21742.c272305764@nixpkgs.nixlore.dev>
In-Reply-To: <21742@nixpkgs.nixlore.dev>
References: <21742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21742#issuecomment-272305764
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 this might have broken the build:
http://hydra.nixos.org/build/46497849/nixlog/1

errors like:
```
thread '[compile-fail] compile-fail/proc-macro/load-panic.rs' panicked at 'explicit panic', /tmp/nix-build-rustc-1.14.drv-0/rust-e8a0123/src/tools/compiletest/src/runtest.rs:2394

---- [compile-fail] compile-fail/macro-crate-doesnt-resolve.rs stdout ----
	

executing x86_64-unknown-linux-gnu/stage2/bin/rustc /tmp/nix-build-rustc-1.14.drv-0/rust-e8a0123/src/test/compile-fail-fulldeps/auxiliary/macro_crate_test.rs -L x86_64-unknown-linux-gnu/test/compile-fail-fulldeps/ --target=x86_64-unknown-linux-gnu --error-format json --crate-type=dylib -L x86_64-unknown-linux-gnu/test/compile-fail-fulldeps/macro-crate-doesnt-resolve.stage2-x86_64-unknown-linux-gnu.compile-fail.libaux -C prefer-dynamic --out-dir x86_64-unknown-linux-gnu/test/compile-fail-fulldeps/macro-crate-doesnt-resolve.stage2-x86_64-unknown-linux-gnu.compile-fail.libaux --cfg rtopt -C rpath -O -L x86_64-unknown-linux-gnu/rt
------stdout------------------------------

------stderr------------------------------
{"message":"could not write output to x86_64-unknown-linux-gnu/test/compile-fail-fulldeps/macro-crate-doesnt-resolve.stage2-x86_64-unknown-linux-gnu.compile-fail.libaux/macro_crate_test.0.o: No such file or directory","code":null,"level":"error","spans":[],"children":[],"rendered":null}

```
