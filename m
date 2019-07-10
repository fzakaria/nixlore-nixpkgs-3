From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systems/doubles.nix: add Apple doubles
Date: Wed, 10 Jul 2019 04:02:29 +0000
Message-ID: <64450.c509898325@nixpkgs.nixlore.dev>
In-Reply-To: <64450@nixpkgs.nixlore.dev>
References: <64450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64450#issuecomment-509898325
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't pass the regression tests for the [`tarball` job](https://hydra.nixos.org/build/95977182/nixlog/1).

```
regression tests for lib failed, got: [ { expected = [ "aarch64-darwin" "aarch64-linux" "aarch64-none" "arm-none" "armv5tel-linux" "armv6l-linux" "armv7a-darwin" "armv7l-linux" "avr-none" "i686-cygwin" "i686-darwin" "i686-freebsd" "i686-linux" "i686-netbsd" "i686-none" "i686-openbsd" "i686-windows" "mipsel-linux" "msp430-none" "powerpc-none" "powerpc64le-linux" "riscv32-linux" "riscv64-linux" "wasm32-wasi" "wasm64-wasi" "x86_64-cygwin" "x86_64-darwin" "x86_64-darwin" "x86_64-freebsd" "x86_64-linux" "x86_64-netbsd" "x86_64-none" "x86_64-openbsd" "x86_64-solaris" "x86_64-windows" ]; name = "testall"; result = [ "aarch64-ios" "aarch64-linux" "aarch64-none" "arm-none" "armv5tel-linux" "armv6l-linux" "armv7a-ios" "armv7l-linux" "avr-none" "i686-cygwin" "i686-freebsd" "i686-ios" "i686-linux" "i686-netbsd" "i686-none" "i686-openbsd" "i686-windows" "mipsel-linux" "msp430-none" "powerpc-none" "powerpc64le-linux" "riscv32-linux" "riscv64-linux" "wasm32-wasi" "wasm64-wasi" "x86_64-cygwin" "x86_64-darwin" "x86_64-freebsd" "x86_64-ios" "x86_64-linux" "x86_64-netbsd" "x86_64-none" "x86_64-openbsd" "x86_64-solaris" "x86_64-windows" ]; } { expected = [ "arm-none" "armv5tel-linux" "armv6l-linux" "armv7l-linux" ]; name = "testarm"; result = [ "arm-none" "armv5tel-linux" "armv6l-linux" "armv7a-darwin" "armv7l-linux" ]; } { expected = [ "x86_64-darwin" ]; name = "testdarwin"; result = [ "aarch64-darwin" "armv7a-darwin" "i686-darwin" "x86_64-darwin" "x86_64-darwin" ]; } { expected = [ "i686-cygwin" "i686-freebsd" "i686-linux" "i686-netbsd" "i686-none" "i686-openbsd" "i686-windows" ]; name = "testi686"; result = [ "i686-cygwin" "i686-darwin" "i686-freebsd" "i686-linux" "i686-netbsd" "i686-none" "i686-openbsd" "i686-windows" ]; } { expected = [ "x86_64-cygwin" "x86_64-darwin" "x86_64-freebsd" "x86_64-linux" "x86_64-netbsd" "x86_64-none" "x86_64-openbsd" "x86_64-solaris" "x86_64-windows" ]; name = "testx86_64"; result = [ "x86_64-cygwin" "x86_64-darwin" "x86_64-darwin" "x86_64-freebsd" "x86_64-linux" "x86_64-netbsd" "x86_64-none" "x86_64-openbsd" "x86_64-solaris" "x86_64-windows" ]; } ]
```

Tests in `lib/tests/systems.nix`. Couldn't exactly figure out how to fix it, sorry.
