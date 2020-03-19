From: "ebkalderon" <ebkalderon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross-compiling OpenSSL 1.1 is broken on most platforms
Date: Thu, 19 Mar 2020 09:58:02 +0000
Message-ID: <82924.c601090039@nixpkgs.nixlore.dev>
In-Reply-To: <82924@nixpkgs.nixlore.dev>
References: <82924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82924#issuecomment-601090039
X-GitHub-Login: ebkalderon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Same here. I encounter this error on `x86_64-linux` -> `gnu64` while building `gcc`:

```
make[2]: Leaving directory '/tmp/nix-build-x86_64-unknown-linux-gnu-stage-static-gcc-debug-9.2.0.drv-0/build/libcpp'
configure: creating cache ./config.cache
checking build system type... x86_64-unknown-linux-gnu
checking host system type... x86_64-unknown-linux-gnu
checking target system type... x86_64-unknown-linux-gnu
checking LIBRARY_PATH variable... ok
checking GCC_EXEC_PREFIX variable... ok
checking whether to place generated files in the source directory... no
checking whether a default linker was specified... yes (/nix/store/0qr07mmbbspjmjlvswz6gf4dgk6vck8m-x86_64-unknown-linux-gnu-binutils-wrapper-2.31.1/bin/x86_64-unknown-linux-gnu-ld)
configure: error: cannot execute: /nix/store/0qr07mmbbspjmjlvswz6gf4dgk6vck8m-x86_64-unknown-linux-gnu-binutils-wrapper-2.31.1/bin/x86_64-unknown-linux-gnu-as: check --with-as or env. var. DEFAULT_ASSEMBLER
make[1]: *** [Makefile:4239: configure-gcc] Error 1
make[1]: Leaving directory '/tmp/nix-build-x86_64-unknown-linux-gnu-stage-static-gcc-debug-9.2.0.drv-0/build'
make: *** [Makefile:935: all] Error 2
builder for '/nix/store/jyr783c8m6ly8wbkq2y0k7amibi121ig-x86_64-unknown-linux-gnu-stage-static-gcc-debug-9.2.0.drv' failed with exit code 2
```
