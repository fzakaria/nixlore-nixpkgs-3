From: "cassandracomar" <cassandracomar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LIBCLANG_PATH environment variable from inside .nix expression
Date: Wed, 02 Jun 2021 22:41:30 +0000
Message-ID: <52447.c853429315@nixpkgs.nixlore.dev>
In-Reply-To: <52447@nixpkgs.nixlore.dev>
References: <52447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52447#issuecomment-853429315
X-GitHub-Login: cassandracomar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that fix alone doesn't appear to fix this:

```
cpp -v /dev/null -o /dev/null                                                                ~/src/github.com/getditto/ditto/hydra
clang version 10.0.1 
Target: x86_64-unknown-linux-gnu
Thread model: posix
InstalledDir: /nix/store/4x92wsm6f18mxrrqb5pxl81swlm9mbpf-clang-10.0.1/bin
 (in-process)
 "/nix/store/4x92wsm6f18mxrrqb5pxl81swlm9mbpf-clang-10.0.1/bin/clang-10" -cc1 -triple x86_64-unknown-linux-gnu -E -disable-free -disable-llvm-verifier -discard-value-names -main-file-name null -mrelocation-model static -mthread-model posix -mframe-pointer=all -fmath-errno -fno-rounding-math -masm-verbose -mconstructor-aliases -munwind-tables -target-cpu x86-64 -dwarf-column-info -fno-split-dwarf-inlining -debugger-tuning=gdb -v -nostdsysteminc -resource-dir /nix/store/4x92wsm6f18mxrrqb5pxl81swlm9mbpf-clang-10.0.1/lib/clang/10.0.1 -internal-isystem /nix/store/4x92wsm6f18mxrrqb5pxl81swlm9mbpf-clang-10.0.1/lib/clang/10.0.1/include -fdebug-compilation-dir /home/cassandra/src/github.com/getditto/ditto/hydra -ferror-limit 19 -fmessage-length 0 -fgnuc-version=4.2.1 -fobjc-runtime=gcc -fdiagnostics-show-option -fcolor-diagnostics -faddrsig -o /dev/null -x c /dev/null
clang -cc1 version 10.0.1 based upon LLVM 10.0.1 default target x86_64-unknown-linux-gnu
ignoring nonexistent directory "/nix/store/4x92wsm6f18mxrrqb5pxl81swlm9mbpf-clang-10.0.1/lib/clang/10.0.1/include"
#include "..." search starts here:
End of search list.
```

the nonexistent directory referenced here is the old "${llvmPackages.libclang}/lib" so a bunch of header files appear to be missing, especially when compiling librocksdb-sys as in the OP:

```
   Compiling librocksdb-sys v6.17.3
error: failed to run custom build command for `librocksdb-sys v6.17.3`

Caused by:
  process didn't exit successfully: `./target/debug/build/librocksdb-sys-6c487f410fda9372/build-script-build` (exit code: 101)
  --- stderr
  rocksdb/include/rocksdb/c.h:65:10: fatal error: 'stdarg.h' file not found
  rocksdb/include/rocksdb/c.h:65:10: fatal error: 'stdarg.h' file not found, err: true
  thread 'main' panicked at 'unable to generate rocksdb bindings: ()', ~/.cargo/registry/src/github.com-1ecc6299db9ec823/librocksdb-sys-6.17.3/build.rs:44:10
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```

I managed to fix this locally by setting `BINDGEN_EXTRA_CLANG_ARGS` per the advice in this blog https://hoverbear.org/blog/rust-bindgen-in-nix/:

```nix
{ ... }:
mkShell {
  nativeBuildInputs = [
      llvmPackages.libclang
      llvmPackages.libcxxClang
      clang
  ];
  LIBCLANG_PATH = "${llvmPackages.libclang.lib}/lib";
  BINDGEN_EXTRA_CLANG_ARGS = "-isystem ${llvmPackages.libclang.lib}/lib/clang/${lib.getVersion clang}/include";
}
```

I tried to look into where the missed update to clang package definitions so I could send a PR but it's a little too large for me to figure out where the problem is occurring.
