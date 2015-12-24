From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add cross-compilation support for go compiler
Date: Thu, 24 Dec 2015 05:02:09 +0000
Message-ID: <3603.c167042941@nixpkgs.nixlore.dev>
In-Reply-To: <3603@nixpkgs.nixlore.dev>
References: <3603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3603#issuecomment-167042941
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried applying the changes to our Go 1.4, but it fails on the first cross-compiler:
```
# Building packages and commands for darwin/386.
runtime
errors
sync/atomic
unicode
unicode/utf8
math
sort
encoding
unicode/utf16
container/list
crypto/subtle
runtime/cgo
container/ring
image/color
sync
runtime/race
container/heap
image/color/palette
io
syscall
hash
crypto/cipher
hash/crc32
crypto/hmac
hash/adler32
hash/crc64
hash/fnv
# runtime/cgo
In file included from /nix/store/483br9kb3f5igsgmb6aqsjhl2ipj2bxr-glibc-2.21/include/features.h:389:0,
                 from /nix/store/483br9kb3f5igsgmb6aqsjhl2ipj2bxr-glibc-2.21/include/errno.h:28,
                 from runtime/cgo/cgo.go:46:
/nix/store/483br9kb3f5igsgmb6aqsjhl2ipj2bxr-glibc-2.21/include/gnu/stubs.h:7:27: fatal error: gnu/stubs-32.h: No such file or directory
 # include <gnu/stubs-32.h>
                           ^
compilation terminated.
```
I don't know why this stopped working, nor how to pull in a 32-bit glibc. If someone can lend a hand here, I can wrap this up and merge it.

On the other hand, Go 1.5 (supposedly) supports cross compilation by default, and since we have Go 1.5, I don't see how cross-compilation is important for Go 1.4 - unless someone actually has a use case for it. So, I'm of the opinion that we should just close this PR.

Thoughts?
