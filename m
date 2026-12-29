From: "ginkogruen" <ginkogruen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gleam: 1.19.2 -> 1.20.0
Date: Tue, 29 Dec 2026 15:42:14 +0000
Message-ID: <605561.c8190905136@nixpkgs.nixlore.dev>
In-Reply-To: <605561@nixpkgs.nixlore.dev>
References: <605561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605561#issuecomment-8190905136
X-GitHub-Login: ginkogruen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@llakala 
I've had a test fail one time on `aarch64-darwin` but after that I couldn't replicate it again (I do have the sandbox disabled I think as it currently is broken for me). Do I disable that one as well?

```sh
error: builder for '/nix/store/2w95sggdgn6fvplhzqxq54xir9apjqmz-gleam-1.20.0-rc3.drv' failed with exit code 101;
       last 25 log lines:
       > test tests::escript_without_main_function ... ok
       > test tests::export_package_interface_generates_file_at_given_path ... ok
       >    Compiled in 0.80s
       > test tests::escript_with_wrong_arity_main_function ... ok
       > test tests::test_deno_specific_configuration ... ok
       > Hello, Joe!
       > test tests::escript_success ... ok
       >     Checked in 0.37s
       > test tests::package_interface ... ok
       >
       > failures:
       >
       > ---- tests::unicode_path stdout ----
       >
       > thread 'tests::unicode_path' (4808990) panicked at test-commands/src/tests.rs:339:6:
       > called `Result::unwrap()` on an `Err` value: Error { kind: NotFound, message: "Path \"/nix/var/nix/b/5gjw8yclcl98qczlcgbbsnrvyb/source/test-commands/packages/hello_joe/build/prod/erlang/hello_joe/ebin/hello_joe@@main.bea#\" does not exist or you don't have access!" }
       > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       >
       >
       > failures:
       >     tests::unicode_path
       >
       > test result: FAILED. 17 passed; 1 failed; 0 ignored; 0 measured; 5 filtered out; finished in 1.15s
       >
       > error: test failed, to rerun pass `-p test-commands --lib`
       For full logs, run:
             nix log /nix/store/2w95sggdgn6fvplhzqxq54xir9apjqmz-gleam-1.20.0-rc3.drv```
