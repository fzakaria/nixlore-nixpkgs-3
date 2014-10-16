From: "pmahoney" <pmahoney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] talloc: Fix linker flags on darwin.
Date: Thu, 16 Oct 2014 19:45:04 +0000
Message-ID: <4557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4557
X-GitHub-Login: pmahoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before this patch, building talloc on darwin (OS X 10.8.5) results in:

```
gcc -dynamiclib -Wl,-search_paths_first -undefined error -o libtalloc.dylib.2.0.1 ./talloc.o  ./libreplace/replace.o ./libreplace/snprintf.o ./libreplace/getpass.o ./libreplace/strptime.o   -install_namelibtalloc.dylib.2
gcc: error: unrecognized command line option '-install_namelibtalloc.dylib.2'
make: *** [libtalloc.dylib.2.0.1] Error 1
```

Setting SONAMEFLAG to either "-install_name " (note trailing space), or
"-Wl,-install_name," results in a successful build. The latter seems
more clear.

I haven't yet tested this lib since the package that depends on it is also giving me fits on darwin for unrelated reasons.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4557
base-commit: 71c34a45e18daa0d09b471fa616613ce6ec2c397
