From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] misc pkgs: Darwin -> Linux cross compilation
Date: Fri, 21 Sep 2018 07:01:02 +0000
Message-ID: <46534.c423434400@nixpkgs.nixlore.dev>
In-Reply-To: <46534@nixpkgs.nixlore.dev>
References: <46534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46534#issuecomment-423434400
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 nodejs-10_x build with sandbox:
```
/usr/bin/libtool -o libz.a adler32.o crc32.o deflate.o infback.o inffast.o inflate.o inftrees.o trees.o zutil.o compress.o uncompr.o gzclose.o gzlib.o gzread.o gzwrite.o
/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash: /usr/bin/libtool: Operation not permitted
make: *** [Makefile:131: libz.a] Error 126
builder for '/nix/store/hji6mhgilrhpja9r9z2z4a0wk0z5djjv-zlib-1.2.11-x86_64-linux-gnu.drv' failed with exit code 2
cannot build derivation '/nix/store/3zx8zk2sh64wwvqqspzdsaz7i44vixfr-nodejs-10.9.0-x86_64-linux-gnu.drv': 1 dependencies couldn't be built
error: build of '/nix/store/3zx8zk2sh64wwvqqspzdsaz7i44vixfr-nodejs-10.9.0-x86_64-linux-gnu.drv' failed
```

nodejs-8_x with sandbox:
```
/usr/bin/libtool -o libz.a adler32.o crc32.o deflate.o infback.o inffast.o inflate.o inftrees.o trees.o zutil.o compress.o uncompr.o gzclose.o gzlib.o gzread.o gzwrite.o
/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash: /usr/bin/libtool: Operation not permitted
make: *** [Makefile:131: libz.a] Error 126
builder for '/nix/store/hji6mhgilrhpja9r9z2z4a0wk0z5djjv-zlib-1.2.11-x86_64-linux-gnu.drv' failed with exit code 2
cannot build derivation '/nix/store/s5hjpfapw68zfwd75625xwsypdz4dqv7-nodejs-8.11.4-x86_64-linux-gnu.drv': 1 dependencies couldn't be built
error: build of '/nix/store/s5hjpfapw68zfwd75625xwsypdz4dqv7-nodejs-8.11.4-x86_64-linux-gnu.drv' failed
```
