From: "mightybyte" <mightybyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghcjs: on Darwin, build unix-compat with libiconv
Date: Tue, 15 Mar 2016 04:39:57 +0000
Message-ID: <13931.c196653324@nixpkgs.nixlore.dev>
In-Reply-To: <13931@nixpkgs.nixlore.dev>
References: <13931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13931#issuecomment-196653324
X-GitHub-Login: mightybyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To elaborate a little more, I was getting this build error when building ghcjs apps via [reflex-platform](https://github.com/reflex-frp/reflex-platform) on OS X 10.11.2.

```
Building zlib-0.6.1.1...
Building unix-compat-0.4.1.4...
Preprocessing library unix-compat-0.4.1.4...
Preprocessing library zlib-0.6.1.1...
ld: library not found for -liconv
clang-3.7: error: linker command failed with exit code 1 (use -v to see invocation)
linking dist/build/System/PosixCompat/Extensions_hsc_make.o failed (exit code 1)
command was: /nix/store/xw7w414343dfa5kzxfhk7sqkfcbba75h-clang-wrapper-3.7.1/bin/clang dist/build/System/PosixCompat/Extensions_hsc_make.o dist/build/System/PosixCompat/Extensions_hsc_utils.o -o dist/build/System/PosixCompat/Extensions_hsc_make -m64 -L/nix/store/rxcq2y7n76aldvpk9g74nkyhm9aq1s7n-ghcjs-0.2.0/lib/ghcjs-0.2.0/unix-2.7.1.0 -L/nix/store/rxcq2y7n76aldvpk9g74nkyhm9aq1s7n-ghcjs-0.2.0/lib/ghcjs-0.2.0/time-1.5.0.1 -L/nix/store/rxcq2y7n76aldvpk9g74nkyhm9aq1s7n-ghcjs-0.2.0/lib/ghcjs-0.2.0/bytestring-0.10.6.0 -L/nix/store/rxcq2y7n76aldvpk9g74nkyhm9aq1s7n-ghcjs-0.2.0/lib/ghcjs-0.2.0/deepseq-1.4.1.1 -L/nix/store/rxcq2y7n76aldvpk9g74nkyhm9aq1s7n-ghcjs-0.2.0/lib/ghcjs-0.2.0/array-0.5.1.0 -L/nix/store/rxcq2y7n76aldvpk9g74nkyhm9aq1s7n-ghcjs-0.2.0/lib/ghcjs-0.2.0/base-4.8.0.0 -liconv -L/nix/store/rxcq2y7n76aldvpk9g74nkyhm9aq1s7n-ghcjs-0.2.0/lib/ghcjs-0.2.0/integer-gmp-0.5.1.0 -L/nix/store/bk763j0mq5vg7yrnidkz9wg1v1w28ab4-gmp-5.1.3/lib -lgmp -L/nix/store/rxcq2y7n76aldvpk9g74nkyhm9aq1s7n-ghcjs-0.2.0/lib/ghcjs-0.2.0/ghc-prim-0.4.0.0 -L/nix/store/rxcq2y7n76aldvpk9g74nkyhm9aq1s7n-ghcjs-0.2.0/lib/ghcjs-0.2.0/rts -lm -ldl
builder for ‘/nix/store/c67zx9339f3fk0ccqrcmgmcdy3i9bjvs-unix-compat-0.4.1.4.drv’ failed with exit code 1
killing process 89470
cannot build derivation ‘/nix/store/gkj9kmy4kmkpgnrcdg7niyjr33ccq8lc-ghcjs-0.2.0.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/gkj9kmy4kmkpgnrcdg7niyjr33ccq8lc-ghcjs-0.2.0.drv’ failed
/Users/mightybyte/.nix-profile/bin/nix-shell: failed to build all dependencies
It looks like a problem occurred.  Please submit an issue at https://github.com/reflex-frp/reflex-platform/issues - include ../deps/reflex-platform/work-on.log to provide more information
```

This change fixes the problem.
