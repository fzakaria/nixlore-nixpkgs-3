From: "itkovian" <itkovian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use proper SDK and command-line tools on OS X 10.11
Date: Wed, 23 Sep 2015 21:59:35 +0000
Message-ID: <9809.c142743646@nixpkgs.nixlore.dev>
In-Reply-To: <9809@nixpkgs.nixlore.dev>
References: <9809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9809#issuecomment-142743646
X-GitHub-Login: itkovian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dhess I've tried building with your changes to the stage3 prehook, but it's still not finding System, e.g., when building bzip2. Seems like it's not picking up the changes at all:

```
...
clang -Wall -Winline -O2 -g -D_FILE_OFFSET_BITS=64 -c decompress.c
clang -Wall -Winline -O2 -g -D_FILE_OFFSET_BITS=64 -c bzlib.c
rm -f libbz2.a
ar cq libbz2.a blocksort.o huffman.o crctable.o randtable.o compress.o decompress.o bzlib.o
ranlib libbz2.a
clang -Wall -Winline -O2 -g -D_FILE_OFFSET_BITS=64 -c bzip2.c
clang -Wall -Winline -O2 -g -D_FILE_OFFSET_BITS=64  -o bzip2 bzip2.o -L. -lbz2
ld: library not found for -lSystem
clang: error: linker command failed with exit code 1 (use -v to see invocation)
```
