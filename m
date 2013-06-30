From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] newsbeuter: add expression
Date: Sun, 30 Jun 2013 08:39:16 +0000
Message-ID: <655.c20244098@nixpkgs.nixlore.dev>
In-Reply-To: <655@nixpkgs.nixlore.dev>
References: <655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/655#issuecomment-20244098
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, I still have some build issues (on NixOS):

```
c++ -ggdb -Iinclude -Istfl -Ifilter -I. -Irss -Wall -Wextra -DLOCALEDIR=\"/usr/local/share/locale\" -I/nix/store/hvn2b0w0icbpczf5vdywl62v1hvi2yd0-sqlite-3.7.16.2/include   -I/nix/store/3caq7hxp0ryf3gwbcv96p8k3zw74kxls-curl-7.30.0/include   -I/nix/store/2x9628kgxsg3fvxjmwlhk76vzw7w1jd8-libxml2-2.9.0/include/libxml2   -I/include   -I/nix/store/p76lp55xmbp4mm7767appc1wli3mcwl4-json-c-0.9/include/json   -I/nix/store/c2rylmj37gfwykh9h3b6271l96x7hknd-openssl-1.0.1e/include   -DHAVE_OPENSSL=1 -o src/urlreader.o -c src/urlreader.cpp
building stfl/feedlist.h
./txt2h.pl stfl/feedlist.stfl .stfl > stfl/feedlist.h
/bin/sh: ./txt2h.pl: /usr/bin/perl: bad interpreter: No such file or directory
make: *** [stfl/feedlist.h] Error 126
builder for `/nix/store/3pcd5pcsgjp8a6vh73i8pymbxn8zs3z8-newsbeuter-2.6.drv' failed with exit code 2
error: build of `/nix/store/3pcd5pcsgjp8a6vh73i8pymbxn8zs3z8-newsbeuter-2.6.drv' failed
```

Seems like /usr/bin/perl must be replaced with ${pkgs.perl}/bin/perl or something.
