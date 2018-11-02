From: "dywedir" <dywedir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bat can't be installed
Date: Fri, 02 Nov 2018 16:28:05 +0000
Message-ID: <49642.c435436359@nixpkgs.nixlore.dev>
In-Reply-To: <49642@nixpkgs.nixlore.dev>
References: <49642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49642#issuecomment-435436359
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report!
I just checked the darwin build and https://github.com/NixOS/nixpkgs/pull/49145/commits/cafecf16afa57863f6981aa7a5adac6f1c29cda6 breaks the tests for me.
Not sure what to do, @Mic92 @LnL7 could you please have a look?

 Part of the output
```
failures:

---- basic stdout ----
thread 'basic' panicked at 'called `Result::unwrap()` on an `Err` value: CargoError { cause: Some(CargoError { kind: CommandFailed, context: Some("   Compiling bat v0.8.0 (/Users/vagrant/bat)\nerror: Could not compile `bat`.\n\nTo learn more, run the command again with --verbose.\n"), cause: None }) }', libcore/result.rs:1009:5
note: Some details are omitted, run with `RUST_BACKTRACE=full` for a verbose backtrace.
stack backtrace:
   0: std::sys::unix::backtrace::tracing::imp::unwind_backtrace
   1: std::sys_common::backtrace::print
   2: std::panicking::default_hook::{{closure}}
   3: std::panicking::default_hook
   4: std::panicking::rust_panic_with_hook
   5: std::panicking::continue_panic_fmt
   6: rust_begin_unwind
   7: core::panicking::panic_fmt
   8: core::result::unwrap_failed
   9: <core::result::Result<T, E>>::unwrap
  10: integration_tests::bat
  11: integration_tests::basic
  12: integration_tests::basic::{{closure}}
  13: core::ops::function::FnOnce::call_once
  14: <F as alloc::boxed::FnBox<A>>::call_box
  15: __rust_maybe_catch_panic

---- concatenate stdout ----
thread 'concatenate' panicked at 'called `Result::unwrap()` on an `Err` value: CargoError { cause: Some(CargoError { kind: CommandFailed, context: Some("    Blocking waiting for file lock on build directory\n   Compiling bat v0.8.0 (/Users/vagrant/bat)\nerror: Could not compile `bat`.\n\nTo learn more, run the command again with --verbose.\n"), cause: None }) }', libcore/result.rs:1009:5
note: Some details are omitted, run with `RUST_BACKTRACE=full` for a verbose backtrace.
stack backtrace:
   0: std::sys::unix::backtrace::tracing::imp::unwind_backtrace
   1: std::sys_common::backtrace::print
   2: std::panicking::default_hook::{{closure}}
   3: std::panicking::default_hook
   4: std::panicking::rust_panic_with_hook
   5: std::panicking::continue_panic_fmt
   6: rust_begin_unwind
   7: core::panicking::panic_fmt
   8: core::result::unwrap_failed
   9: <core::result::Result<T, E>>::unwrap
  10: integration_tests::bat
  11: integration_tests::concatenate
  12: integration_tests::concatenate::{{closure}}
  13: core::ops::function::FnOnce::call_once
  14: <F as alloc::boxed::FnBox<A>>::call_box
  15: __rust_maybe_catch_panic
```
