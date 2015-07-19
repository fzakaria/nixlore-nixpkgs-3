From: "mk0x9" <mk0x9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build mpd on darwin
Date: Sun, 19 Jul 2015 09:07:48 +0000
Message-ID: <8880.c122641080@nixpkgs.nixlore.dev>
In-Reply-To: <8880@nixpkgs.nixlore.dev>
References: <8880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8880#issuecomment-122641080
X-GitHub-Login: mk0x9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compilation fails on throw from boost library and mpd sources are compiling with `-fno-exceptions`, so I've added `CXXFLAGS = "-DBOOST_NO_EXCEPTIONS"` to mpd expression but still no luck here.

```
# split for convenience 
clang++ -DHAVE_CONFIG_H -I.  -I./src -D_REENTRANT \
-isystem /nix/store/hgmi6lhgds4r9cwh1bifyzjcwdj43af8-glib-2.44.0/include/glib-2.0 \
-isystem /nix/store/hgmi6lhgds4r9cwh1bifyzjcwdj43af8-glib-2.44.0/lib/glib-2.0/include  \
-DSYSTEM_CONFIG_FILE_LOCATION='"/nix/store/f9wbmn8dqvwrg8i13rrx8nzc6npqyjzj-mpd-0.19.9/etc/mpd.conf"'    \
-I/nix/store/57hmqg5jhhwgfxcv7mq2fjcivgz1qmpp-sqlite-3.8.10.2/include   \
-std=gnu++0x -D_THREAD_SAFE -pthread -DBOOST_NO_EXCEPTIONS \
-fvisibility=hidden -fno-threadsafe-statics -fmerge-all-constants -fno-exceptions -fno-rtti \
-ffast-math -ftree-vectorize -Wall -Wextra -Wmissing-declarations -Wshadow \
-Wpointer-arith -Wcast-qual -Wwrite-strings -Wsign-compare -c -o src/output/libmpd_a-OutputPrint.o \
`test -f 'src/output/OutputPrint.cxx' || echo './'`src/output/OutputPrint.cxx
In file included from src/output/OutputPrint.cxx:29:
In file included from ./src/client/Client.hxx:30:
In file included from include/boost/intrusive/list.hpp:24:
In file included from include/boost/intrusive/list_hook.hpp:25:
include/boost/intrusive/circular_list_algorithms.hpp:478:16: error: cannot use 'throw' with exceptions disabled
               throw;
               ^
1 error generated.
```
