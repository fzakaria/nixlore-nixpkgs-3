From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libffi stopped working recently on nixos-rebuild
Date: Mon, 17 Dec 2018 22:30:01 +0000
Message-ID: <52283.c448023595@nixpkgs.nixlore.dev>
In-Reply-To: <52283@nixpkgs.nixlore.dev>
References: <52283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52283#issuecomment-448023595
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it's actually libffi that broke... It's just the way gnustep-base is tesing libffi, namely

```
configure:10604: clang -o conftest -g -O2  -I/nix/store/yj26ld5gwh5s0av0karvrx5q8cbrz4j4-gnustep-make-2.7.0/local/include -I/nix/store/yj26ld5gwh5s0av0karvrx5q8cbrz4j4-gnustep-make-2.7.0/local/include -I/nix/store/yj26ld5gwh5s0av0karvrx5q8cbrz4j4-gnustep-make-2.7.0/include -I/nix/store/c8nj85khq01x5smzf7yqsy9s4n6m3wnw-libffi-3.2.1-dev/include  -L/nix/store/yj26ld5gwh5s0av0karvrx5q8cbrz4j4-gnustep-make-2.7.0/local/lib -L/nix/store/yj26ld5gwh5s0av0karvrx5q8cbrz4j4-gnustep-make-2.7.0/local/lib -L/nix/store/yj26ld5gwh5s0av0karvrx5q8cbrz4j4-gnustep-make-2.7.0/lib conftest.c -L/nix/store/la0i822ih43zjkggl9b2v05w4i2l4hs0-libffi-3.2.1/lib/../lib64 -lffi -lbfd -lrt -ldl  -lpthread -lz >&5
configure:10604: $? = 0
configure:10604: ./conftest
./conftest: error while loading shared libraries: libbfd-2.30.so: cannot open shared object file: No such file or directory
configure:10604: $? = 127
```

In particular, note `-lbfd` on the first line without a corresponding `-L`.

Rather strangely, earlier tests specifically for bfd seem to have succeeded. Eg: 

```
configure:8798: checking for bfd_openr in -lbfd
configure:8823: clang -o conftest -g -O2  -I/nix/store/yj26ld5gwh5s0av0karvrx5q8cbrz4j4-gnustep-make-2.7.0/local/include -I/nix/store/yj26ld5gwh5s0av0karvrx5q8cbrz4j4-gnustep-make-2.7.0/local/include -I/nix/store/yj26ld5gwh5s0av0karvrx5q8cbrz4j4-gnustep-make-2.7.0/include  -L/nix/store/yj26ld5gwh5s0av0karvrx5q8cbrz4j4-gnustep-make-2.7.0/local/lib -L/nix/store/yj26ld5gwh5s0av0karvrx5q8cbrz4j4-gnustep-make-2.7.0/local/lib -L/nix/store/yj26ld5gwh5s0av0karvrx5q8cbrz4j4-gnustep-make-2.7.0/lib conftest.c -lbfd  -lrt -ldl  -lpthread >&5
configure:8823: $? = 0
```

I'm not sure how...
