From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] Stdenv updates
Date: Thu, 12 Jun 2014 10:47:51 +0000
Message-ID: <2798.c45877410@nixpkgs.nixlore.dev>
In-Reply-To: <2798@nixpkgs.nixlore.dev>
References: <2798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2798#issuecomment-45877410
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I just tried rebuilding my world using this branch, and several hundreds of derivations failed to build, likely due to core dependencies failing.  Here's one:

```
libtool -o libz.a adler32.o crc32.o deflate.o infback.o inffast.o inflate.o inftrees.o trees.o zutil.o compress.o uncompr.o gzclose.o gzlib.o gzread.o gzwrite.o
gcc -O3  -DNO_FSEEKO -DNO_STRERROR -DNO_vsnprintf -o example example.o -L. libz.a
clang: error: unsupported option '-static-libgcc'
make: *** [example] Error 1
builder for `/nix/store/vdffhn49pbrj53sqaxyq4mvh9x97bfkh-zlib-1.2.8.drv' failed with exit code 2
```
