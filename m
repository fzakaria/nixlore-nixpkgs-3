From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rls: tie version to rustc's
Date: Sat, 17 Aug 2019 13:27:35 +0000
Message-ID: <66728.c522236414@nixpkgs.nixlore.dev>
In-Reply-To: <66728@nixpkgs.nixlore.dev>
References: <66728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66728#issuecomment-522236414
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a way to convince cargo to build the modified source anyhow?

This is from aarch64:

```
patching sources
updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./vendor/backtrace-sys/src/libbacktrace/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./vendor/jemalloc-sys/jemalloc/build-aux/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./vendor/lzma-sys/xz-5.2.3/build-aux/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./src/llvm-project/llvm/cmake/config.guess
Updating Autotools / GNU config script to a newer upstream version: ./src/llvm-emscripten/cmake/config.guess
Updating Autotools / GNU config script to a newer upstream version: ./vendor/backtrace-sys/src/libbacktrace/config.guess
Updating Autotools / GNU config script to a newer upstream version: ./vendor/jemalloc-sys/jemalloc/build-aux/config.guess
Updating Autotools / GNU config script to a newer upstream version: ./vendor/lzma-sys/xz-5.2.3/build-aux/config.guess
configuring
[target."aarch64-unknown-linux-gnu"]
"linker" = "/nix/store/klyy5lnql0b551qv31x760yyk2cv929x-gcc-wrapper-7.4.0/bin/cc"
building
/build/rustc-1.36.0-src/src/tools/rls /build/rustc-1.36.0-src
++ env CC_aarch64-unknown-linux-gnu=/nix/store/klyy5lnql0b551qv31x760yyk2cv929x-gcc-wrapper-7.4.0/bin/cc CXX_aarch64-unknown-linux-gnu=/nix/store/klyy5lnql0b551qv31x760yyk2cv929x-gcc-wrapper-7.4.0/bin/c++ CC_aarch64-unknown-linux-gnu=/nix/store/klyy5lnql0b551qv31x760yyk2cv929x-gcc-wrapper-7.4.0/bin/cc CXX_aarch64-unknown-linux-gnu=/nix/store/klyy5lnql0b551qv31x760yyk2cv929x-gcc-wrapper-7.4.0/bin/c++ cargo build --release --target aarch64-unknown-linux-gnu --frozen
error: the listed checksum of `/build/rustc-1.36.0-src/vendor/backtrace-sys/src/libbacktrace/config.sub` has changed:
expected: c8e70ab53f04d2f2b0280aa0e8a5432e90a902bfa2af7b0854168eb1fb3a84c0
actual:   64db5b1ae1f0f32ba554e57c2f88d1c05d4272d195c2b05f4db34f87bb4ac944
directory sources are not intended to be edited, if modifications are required then it is recommended that [replace] is used with a forked copy of the source
builder for '/nix/store/lz8rxa8jad080c13qr75lgmg7j2pxiky-rls-1.36.0.drv' failed with exit code 101
error: build of '/nix/store/lz8rxa8jad080c13qr75lgmg7j2pxiky-rls-1.36.0.drv' failed
```
