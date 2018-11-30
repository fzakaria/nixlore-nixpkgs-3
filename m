From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mythes: doesn't build on master
Date: Fri, 30 Nov 2018 23:01:51 +0000
Message-ID: <51297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51297
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

See the issue title.

### Steps to reproduce

```
$ nix-build -A mythes
...
/nix/store/az8gqspcfqr3fdhkscz60qhjnxdh5ggs-bash-4.4-p23/bin/bash ./libtool --tag=CXX   --mode=link g++  -g -O2   -o example example.o libmythes-1.2.la -L/nix/store/ba81s8nwzg1i4qhzm1gmdfx839mfs5km-hunspell-1.7.0/lib -lhunspell-1.7
libtool: link: g++ -g -O2 -o .libs/example example.o  ./.libs/libmythes-1.2.so -L/nix/store/ba81s8nwzg1i4qhzm1gmdfx839mfs5km-hunspell-1.7.0/lib /nix/store/ba81s8nwzg1i4qhzm1gmdfx839mfs5km-hunspell-1.7.0/lib/libhunspell-1.7.so -ltinfo /nix/store/x3jacyl2lp46wcd6n9qyn07rhafnsp1q-gcc-7.3.0-lib/lib/../lib64/libstdc++.so -lm -Wl,-rpath -Wl,/nix/store/74f00y6mg28smgnxjb5q5f96knyprw86-mythes-1.2.4/lib -Wl,-rpath -Wl,/nix/store/x3jacyl2lp46wcd6n9qyn07rhafnsp1q-gcc-7.3.0-lib/lib/../lib64 -Wl,-rpath -Wl,/nix/store/ba81s8nwzg1i4qhzm1gmdfx839mfs5km-hunspell-1.7.0/lib
/nix/store/6s8dkfj3irwv52cap2hd9k7gaddklfs1-binutils-2.30/bin/ld: cannot find -ltinfo
collect2: error: ld returned 1 exit status
make[1]: *** [Makefile:383: example] Error 1
make[1]: Leaving directory '/build/mythes-1.2.4'
make: *** [Makefile:284: all] Error 2
builder for '/nix/store/hvng6msqls4rnqyx9mzndq23dnnj08qj-mythes-1.2.4.drv' failed with exit code 2
error: build of '/nix/store/hvng6msqls4rnqyx9mzndq23dnnj08qj-mythes-1.2.4.drv' failed
```

## Technical details

nixpkgs @ a296b6eda746c4e06986cb961a384f6fc99ed449

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51297
