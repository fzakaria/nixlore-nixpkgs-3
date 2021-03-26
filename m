From: "rpearce" <rpearce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R example fails with ld: library not found for -liconv
Date: Fri, 26 Mar 2021 01:52:39 +0000
Message-ID: <42902.c807872245@nixpkgs.nixlore.dev>
In-Reply-To: <42902@nixpkgs.nixlore.dev>
References: <42902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42902#issuecomment-807872245
X-GitHub-Login: rpearce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been getting this using master for the past week or so and always failing on compiling `procs v0.11.4` with rust. What's funny is I have the exact same Nix setup on my work computer (Macbook Pro from 2018 with latest macOS), but the error is on my personal Macbook Pro from 2013 running Catalina 10.15.7.

This exact error seems to be happening with any rust-based nix package.

Expand this to see the error
<pre>`
   Compiling toml v0.5.8
   Compiling hyper v0.13.10
   Compiling hyperlocal v0.7.0
   Compiling dockworker v0.0.22
   Compiling procs v0.11.4 (/private/tmp/nix-build-procs-0.11.4.drv-0/source)
error: linking with `/nix/store/kdb6mr4whml4dlyxbwhsv4zy90qbmbk4-clang-wrapper-7.1.0/bin/cc` failed: exit code: 1
  |
  = note: "/nix/store/kdb6mr4whml4dlyxbwhsv4zy90qbmbk4-clang-wrapper-7.1.0/bin/cc" "-m64" "-arch" "x86_64" "-L" "/nix/store/dkd2mzd27flf75g9nprg0civx9hwgchh-rustc-1.50.0/lib/rustlib/x86_64-apple-darwin/lib" "/private/tmp/nix-build-procs-0.11.4.drv-0/source/target/x86_64-apple-darwin/release/deps/procs.procs.hv73vwnx-cgu.0.rcgu.o" "-o" "/private/tmp/nix-build-procs-0.11.4.drv-0/source/target/x86_64-apple-darwin/release/deps/procs" "-Wl,-dead_strip" "-nodefaultlibs" "-L" "/private/tmp/nix-build-procs-0.11.4.drv-0/source/target/x86_64-apple-darwin/release/deps" "-L" "/private/tmp/nix-build-procs-0.11.4.drv-0/source/target/release/deps" "-L" "/private/tmp/nix-build-procs-0.11.4.drv-0/source/target/x86_64-apple-darwin/release/build/backtrace-sys-51a7809984259ee0/out" "-L" "/nix/store/dkd2mzd27flf75g9nprg0civx9hwgchh-rustc-1.50.0/lib/rustlib/x86_64-apple-darwin/lib" "/nix/store/dkd2mzd27flf75g9nprg0civx9hwgchh-rustc-1.50.0/lib/rustlib/x86_64-apple-darwin/lib/libcompiler_builtins-36c5611c149fc184.rlib" "-lc" "-lproc" "-lproc" "-lproc" "-lproc" "-liconv" "-lSystem" "-lresolv" "-lc" "-lm"
  = note: ld: library not found for -liconv
          clang-7: error: linker command failed with exit code 1 (use -v to see invocation)

error: aborting due to previous error

error: could not compile `procs`
`</pre>

Here are my system details:
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.6.0, macOS 10.15.7`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4pre20210317_8a5203d`
 - channels(rpearce): `"home-manager, nixpkgs-21.05pre277683.4e0d3868c67"`
 - nixpkgs: `/Users/rpearce/.nix-defexpr/channels/nixpkgs`
```
