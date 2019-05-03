From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_7: 7.0.1 -> 7.1.0
Date: Fri, 03 May 2019 17:03:55 +0000
Message-ID: <60068.c489168134@nixpkgs.nixlore.dev>
In-Reply-To: <60068@nixpkgs.nixlore.dev>
References: <60068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60068#issuecomment-489168134
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill Another issue that may not be directly related to this update but looks to be caused by the version bump:

https://hydra.nixos.org/build/92930990/nixlog/3/tail

```
--- stderr
llvm-config: error: libLLVM-7.1.dylib is missing
thread 'main' panicked at 'command did not execute successfully: "/nix/store/5ffmj0j7px7xwawrb25bwxxhab633gvg-llvm-7.1.0/bin/llvm-config" "--link-shared" "--libs" "--system-libs" "aarch64" "amdgpu" "arm" "asmparser" "bitreader" "bitwriter" "hexagon" "instrumentation" "interpreter" "ipo" "linker" "lto" "mcjit" "mips" "msp430" "nvptx" "powerpc" "sparc" "systemz" "webassembly" "x86"
expected success, got: exit code: 1', src/build_helper/lib.rs:134:9
note: Run with `RUST_BACKTRACE=1` environment variable to display a backtrace.
```

Maybe some patch in the llvm script needs to be updated?
