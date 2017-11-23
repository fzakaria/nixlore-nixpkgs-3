From: "ben0x539" <ben0x539@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Thu, 23 Nov 2017 15:15:05 +0000
Message-ID: <31150.c346643520@nixpkgs.nixlore.dev>
In-Reply-To: <31150@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#issuecomment-346643520
X-GitHub-Login: ben0x539
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, am I doing this wrong? I checked out the PR branch and said `nix-build -A carnix .` but it fails unable to link to sqlite.
```
$ nix-build -A carnix .
these derivations will be built:
  /nix/store/ajyhqkgddr9p7d2ydpbn8dc0x7933pab-rust_carnix-0.4.8.drv
building path(s) ‘/nix/store/dyh9n8gbd443nkdshvqsmxmz7clillvq-rust_carnix-0.4.8’
unpacking sources
unpacking source archive /nix/store/i0na6fzgl7zr1zjlb5i1ygvmc5hz89n5-carnix-0.4.8.tar.gz
source root is carnix-0.4.8.tar.gz
patching sources
configuring
no configure script, doing nothing
building
Building src/main.rs (carnix)
/nix/store/dl508ngmyfglplp338np4lnx98prwsbd-stdenv-darwin/setup: line 1267: 1: command not found
warning: redundant linker flag specified for library `sqlite3`

error: linking with `/nix/store/a0w5haw33gj1v1rqp9rdgr3wxk0zsnjh-clang-wrapper-4.0.1/bin/cc` failed: exit code: 1
  |
  = note: "/nix/store/a0w5haw33gj1v1rqp9rdgr3wxk0zsnjh-clang-wrapper-4.0.1/bin/cc" "-m64" "-L" "/nix/store/fdxhp0awqpbpnyh9m9pcghn2gv9201hw-rustc-1.20.0/lib/rustlib/x86_64-apple-darwin/lib" "target/bin/carnix.0.o" "-o" "target/bin/carnix" "target/bin/carnix.crate.allocator.o" "-Wl,-dead_strip" "-nodefaultlibs" "-L" "target/deps" "-L" "/nix/store/fdxhp0awqpbpnyh9m9pcghn2gv9201hw-rustc-1.20.0/lib/rustlib/x86_64-apple-darwin/lib" "-l" "sqlite3" "/nix/store/v0nphzrq9x9dyxcjwbnlgbl4kcgwpraq-rust_toml-0.4.5/libtoml-2735bf4a6a.rlib" "/nix/store/rx5iggp66fjyks5rsx075ixs56gc2m0m-rust_tempdir-0.3.5/libtempdir-9342f90e62.rlib" "/nix/store/f6zdj12g84i485ai0gd28cbk87xkcqif-rust_clap-2.27.1/libclap-0d0f70b4fe.rlib" "/nix/store/f6zdj12g84i485ai0gd28cbk87xkcqif-rust_clap-2.27.1/libatty-66c26dbe31.rlib" "/nix/store/f6zdj12g84i485ai0gd28cbk87xkcqif-rust_clap-2.27.1/libstrsim-8568087bce.rlib" "/nix/store/f6zdj12g84i485ai0gd28cbk87xkcqif-rust_clap-2.27.1/libtextwrap-e7bdb5aa8c.rlib" "/nix/store/f6zdj12g84i485ai0gd28cbk87xkcqif-rust_clap-2.27.1/libunicode_width-b4fa2bf9fc.rlib" "/nix/store/88x4zgsh6a3g2n16n36rjm35xza63q0z-rust_rusqlite-0.12.0/librusqlite-d9b4a7a10c.rlib" "/nix/store/88x4zgsh6a3g2n16n36rjm35xza63q0z-rust_rusqlite-0.12.0/libtime-ef69666bca.rlib" "/nix/store/88x4zgsh6a3g2n16n36rjm35xza63q0z-rust_rusqlite-0.12.0/libbitflags-246b914aa2.rlib" "/nix/store/88x4zgsh6a3g2n16n36rjm35xza63q0z-rust_rusqlite-0.12.0/liblibsqlite3_sys-3a62db5783.rlib" "/nix/store/61px6wnf8r6f5a96xd5hp1wa0zn2a46x-rust_nom-3.2.1/libnom-ab93402e0b.rlib" "/nix/store/rx5iggp66fjyks5rsx075ixs56gc2m0m-rust_tempdir-0.3.5/librand-a40756c12b.rlib" "/nix/store/f6zdj12g84i485ai0gd28cbk87xkcqif-rust_clap-2.27.1/libansi_term-3f2b550650.rlib" "/nix/store/f6zdj12g84i485ai0gd28cbk87xkcqif-rust_clap-2.27.1/libvec_map-d88cf7dc0d.rlib" "/nix/store/8mdwb0bwabl95m6yhidgjlpnp4050zhn-rust_serde_json-1.0.5/libserde_json-16c81cb81c.rlib" "/nix/store/8mdwb0bwabl95m6yhidgjlpnp4050zhn-rust_serde_json-1.0.5/libitoa-4015f2752a.rlib" "/nix/store/v0nphzrq9x9dyxcjwbnlgbl4kcgwpraq-rust_toml-0.4.5/libserde-64d6ac33f7.rlib" "/nix/store/8mdwb0bwabl95m6yhidgjlpnp4050zhn-rust_serde_json-1.0.5/libnum_traits-325d97d934.rlib" "/nix/store/8mdwb0bwabl95m6yhidgjlpnp4050zhn-rust_serde_json-1.0.5/libdtoa-1f694bf88b.rlib" "/nix/store/z7cibqiqnjsgj53y8iazpcpxqgs9rcgg-rust_env_logger-0.4.3/libenv_logger-44fd8c2574.rlib" "/nix/store/p3vg8pllcvwizmkx5gwmps4ffsqhg24y-rust_regex-0.2.2/libregex-179326db63.rlib" "/nix/store/p3vg8pllcvwizmkx5gwmps4ffsqhg24y-rust_regex-0.2.2/libutf8_ranges-318fb6c9d8.rlib" "/nix/store/p3vg8pllcvwizmkx5gwmps4ffsqhg24y-rust_regex-0.2.2/libregex_syntax-4608e8f900.rlib" "/nix/store/p3vg8pllcvwizmkx5gwmps4ffsqhg24y-rust_regex-0.2.2/libthread_local-3ca8196102.rlib" "/nix/store/p3vg8pllcvwizmkx5gwmps4ffsqhg24y-rust_regex-0.2.2/liblazy_static-51082a0e0a.rlib" "/nix/store/p3vg8pllcvwizmkx5gwmps4ffsqhg24y-rust_regex-0.2.2/libunreachable-fcd37cad00.rlib" "/nix/store/p3vg8pllcvwizmkx5gwmps4ffsqhg24y-rust_regex-0.2.2/libvoid-bd0fd78eae.rlib" "/nix/store/p3vg8pllcvwizmkx5gwmps4ffsqhg24y-rust_regex-0.2.2/libaho_corasick-3984c92661.rlib" "/nix/store/p3vg8pllcvwizmkx5gwmps4ffsqhg24y-rust_regex-0.2.2/libmemchr-ef7f45a7a5.rlib" "/nix/store/m1h6l7i975j1f2gsbykn33lm1k8lm4a1-rust_log-0.3.8/liblog-4ed683d9af.rlib" "/nix/store/88x4zgsh6a3g2n16n36rjm35xza63q0z-rust_rusqlite-0.12.0/liblru_cache-b6761b8d9a.rlib" "/nix/store/88x4zgsh6a3g2n16n36rjm35xza63q0z-rust_rusqlite-0.12.0/liblinked_hash_map-872f450139.rlib" "/nix/store/m4723vrpap96prib4b7frasqnwkv82dg-rust_error-chain-0.11.0/liberror_chain-e3c9b7a037.rlib" "/nix/store/m4723vrpap96prib4b7frasqnwkv82dg-rust_error-chain-0.11.0/libbacktrace-346f01968d.rlib" "/nix/store/m4723vrpap96prib4b7frasqnwkv82dg-rust_error-chain-0.11.0/libcfg_if-b3fb8f9403.rlib" "/nix/store/rx5iggp66fjyks5rsx075ixs56gc2m0m-rust_tempdir-0.3.5/liblibc-830180da67.rlib" "/nix/store/fdxhp0awqpbpnyh9m9pcghn2gv9201hw-rustc-1.20.0/lib/rustlib/x86_64-apple-darwin/lib/libstd-6227198845c1feb5.rlib" "/nix/store/fdxhp0awqpbpnyh9m9pcghn2gv9201hw-rustc-1.20.0/lib/rustlib/x86_64-apple-darwin/lib/libpanic_unwind-5db6d8fea89ff39e.rlib" "/nix/store/fdxhp0awqpbpnyh9m9pcghn2gv9201hw-rustc-1.20.0/lib/rustlib/x86_64-apple-darwin/lib/liballoc_jemalloc-73509875d4114e8f.rlib" "/nix/store/fdxhp0awqpbpnyh9m9pcghn2gv9201hw-rustc-1.20.0/lib/rustlib/x86_64-apple-darwin/lib/libunwind-84192308719918c7.rlib" "/nix/store/fdxhp0awqpbpnyh9m9pcghn2gv9201hw-rustc-1.20.0/lib/rustlib/x86_64-apple-darwin/lib/liballoc_system-e225f0374ef870c7.rlib" "/nix/store/fdxhp0awqpbpnyh9m9pcghn2gv9201hw-rustc-1.20.0/lib/rustlib/x86_64-apple-darwin/lib/liblibc-436521e855ff6ff2.rlib" "/nix/store/fdxhp0awqpbpnyh9m9pcghn2gv9201hw-rustc-1.20.0/lib/rustlib/x86_64-apple-darwin/lib/liballoc-7669324e515ad732.rlib" "/nix/store/fdxhp0awqpbpnyh9m9pcghn2gv9201hw-rustc-1.20.0/lib/rustlib/x86_64-apple-darwin/lib/libstd_unicode-f59fbc6ae6fdb93a.rlib" "/nix/store/fdxhp0awqpbpnyh9m9pcghn2gv9201hw-rustc-1.20.0/lib/rustlib/x86_64-apple-darwin/lib/librand-f84b1d45fd9ecb61.rlib" "/nix/store/m4723vrpap96prib4b7frasqnwkv82dg-rust_error-chain-0.11.0/librustc_demangle-eea0553158.rlib" "/nix/store/fdxhp0awqpbpnyh9m9pcghn2gv9201hw-rustc-1.20.0/lib/rustlib/x86_64-apple-darwin/lib/libcore-43eee203071047d9.rlib" "/nix/store/fdxhp0awqpbpnyh9m9pcghn2gv9201hw-rustc-1.20.0/lib/rustlib/x86_64-apple-darwin/lib/libcompiler_builtins-839058b0fc7e0985.rlib" "-l" "sqlite3" "-l" "System" "-l" "resolv" "-l" "pthread" "-l" "c" "-l" "m"
  = note: ld: library not found for -lsqlite3
          clang-4.0: error: linker command failed with exit code 1 (use -v to see invocation)


error: aborting due to previous error

builder for ‘/nix/store/ajyhqkgddr9p7d2ydpbn8dc0x7933pab-rust_carnix-0.4.8.drv’ failed with exit code 101
error: build of ‘/nix/store/ajyhqkgddr9p7d2ydpbn8dc0x7933pab-rust_carnix-0.4.8.drv’ failed
```
