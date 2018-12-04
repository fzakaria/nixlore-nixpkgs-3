From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross-compiling redis with armv7l-unknown-linux-gnueabi fails
Date: Tue, 04 Dec 2018 20:49:30 +0000
Message-ID: <51517.c444252677@nixpkgs.nixlore.dev>
In-Reply-To: <51517@nixpkgs.nixlore.dev>
References: <51517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51517#issuecomment-444252677
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are several problems, one hiredis it does not find the ar:

https://github.com/redis/hiredis/pull/632

Then redis compiles the Makefile without passing hostcc to the configure flag: 

```
MAKE jemalloc
cd jemalloc && ./configure --with-version=5.1.0-0-g0 --with-lg-quantum=3 --with-jemalloc-prefix=je_ --enable-cc-silence CFLAGS="-std=gnu99 -Wall -pipe -g3 -O3 -funroll-loops " LDFLAGS=""
configure: WARNING: unrecognized options: --enable-cc-silence
checking for xsltproc... false
checking for gcc... aarch64-unknown-linux-gnu-gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables...
checking whether we are cross compiling... configure: error: in `/tmp/nix-build-redis-5.0.1-aarch64-unknown-linux-gnu.drv-0/redis-5.0.1/deps/jemalloc':
configure: error: cannot run C compiled programs.
If you meant to cross compile, use `--host'.
See `config.log' for more details
make: *** [Makefile:80: jemalloc] Error 1
```
