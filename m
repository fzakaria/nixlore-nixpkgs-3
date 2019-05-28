From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-make: 0.19.2 -> 0.19.3
Date: Tue, 28 May 2019 07:10:34 +0000
Message-ID: <62139.c496393133@nixpkgs.nixlore.dev>
In-Reply-To: <62139@nixpkgs.nixlore.dev>
References: <62139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62139#issuecomment-496393133
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't run for me in nix-review.

```

[nix-shell:~/.cache/nix-review/pr-62139-4/results/cargo-make/bin]$ ./cargo-make 
thread 'main' panicked at 'cargo-make not invoked via cargo command.', src/lib/cli.rs:127:21
note: Run with `RUST_BACKTRACE=1` environment variable to display a backtrace.

[nix-shell:~/.cache/nix-review/pr-62139-4/results/cargo-make/bin]$ RUST_BACKTRACE=1 ./cargo-make 
thread 'main' panicked at 'cargo-make not invoked via cargo command.', src/lib/cli.rs:127:21
stack backtrace:
   0: std::sys::unix::backtrace::tracing::imp::unwind_backtrace
   1: std::sys_common::backtrace::print
   2: std::panicking::default_hook::{{closure}}
   3: std::panicking::default_hook
   4: std::panicking::rust_panic_with_hook
   5: std::panicking::continue_panic_fmt
   6: std::panicking::begin_panic_fmt
   7: cli::cli::run_cli
   8: cli::run_cli
   9: cargo_make::main
  10: std::rt::lang_start::{{closure}}
  11: std::panicking::try::do_call
  12: __rust_maybe_catch_panic
  13: std::rt::lang_start_internal
  14: main
  15: __libc_start_main
  16: _start
```
