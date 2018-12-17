From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libffi stopped working recently on nixos-rebuild
Date: Mon, 17 Dec 2018 20:11:05 +0000
Message-ID: <52283.c447982125@nixpkgs.nixlore.dev>
In-Reply-To: <52283@nixpkgs.nixlore.dev>
References: <52283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52283#issuecomment-447982125
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For future debugging, you should always include config.log when the configure script fails. Reproducing it, this is the error:

```
configure:10183: clang -o conftest -g -O2  -I/nix/store/yj26ld5gwh5s0av0karvrx5q8cbrz4j4-gnustep-make-2.7.0/local/include -I/nix/store/yj26ld5gwh5s0av0karvrx5q8cbrz4j4-gnustep-make-2.7.0/local/include -I/nix/store/yj26ld5gwh5s0av0karvrx5q8cbrz4j4-gnustep-make-2.7.0/include  -L/nix/store/yj26ld5gwh5s0av0karvrx5q8cbrz4j4-gnustep-make-2.7.0/local/lib -L/nix/store/yj26ld5gwh5s0av0karvrx5q8cbrz4j4-gnustep-make-2.7.0/local/lib -L/nix/store/yj26ld5gwh5s0av0karvrx5q8cbrz4j4-gnustep-make-2.7.0/lib conftest.c -lbfd -lrt -ldl  -lpthread -lz >&5
In file included from conftest.c:226:
././config/config.proccmd.c:20:36: warning: implicit declaration of function 'getpid' is invalid in C99 [-Wimplicit-function-declaration]
  sprintf(buf, "/proc/%d/cmdline", getpid());
                                   ^
1 warning generated.
configure:10183: $? = 0
configure:10183: ./conftest
./conftest: error while loading shared libraries: libbfd-2.30.so: cannot open shared object file: No such file or directory
configure:10183: $? = 127
configure: program exited with status 127
```

The breaking commit appears to be: beb063a1031c08df77996d97e4f6f9a2da1d911a

not sure what is going on though.
