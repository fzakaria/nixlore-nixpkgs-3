From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] luaposix: 33.4.0 -> 34.0.4, add dependencies
Date: Fri, 09 Mar 2018 11:15:04 +0000
Message-ID: <35581.c371785061@nixpkgs.nixlore.dev>
In-Reply-To: <35581@nixpkgs.nixlore.dev>
References: <35581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35581#issuecomment-371785061
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35581&attempt_id=8eac38c5-3c2a-49ad-a886-4098fde9ee81)

Partial log (click to expand)
```
clang -O2 -fPIC -bundle -undefined dynamic_lookup -all_load   -D_POSIX_C_SOURCE=200809L -DPACKAGE='"luaposix"' -D_FORTIFY_SOURCE=2 -D_DARWIN_C_SOURCE -DNDEBUG -D_BSD_SOURCE -DVERSION='"34.0.4"' -D_XOPEN_SOURCE=700 -Iext/include -I-I/nix/store/7i6hk6ldz1fiil7j5k3mqb0lx9dwwwac-lua-5.2.3/include ext/posix/libgen.c -o macosx/posix/libgen.so
clang -O2 -fPIC -bundle -undefined dynamic_lookup -all_load   -DHAVE_CRYPT_H=0 -DNDEBUG -D_BSD_SOURCE -DVERSION='"34.0.4"' -D_FORTIFY_SOURCE=2 -D_POSIX_C_SOURCE=200809L -DPACKAGE='"luaposix"' -DHAVE_GETHOSTID -DHAVE_DECL_FDATASYNC=0 -DHAVE_FDATASYNC -DHAVE_CRYPT -D_DARWIN_C_SOURCE -D_XOPEN_SOURCE=700 -Iext/include -I-I/nix/store/7i6hk6ldz1fiil7j5k3mqb0lx9dwwwac-lua-5.2.3/include ext/posix/unistd.c -o macosx/posix/unistd.so
clang -O2 -fPIC -bundle -undefined dynamic_lookup -all_load   -D_POSIX_C_SOURCE=200809L -DPACKAGE='"luaposix"' -D_FORTIFY_SOURCE=2 -D_DARWIN_C_SOURCE -DNDEBUG -D_BSD_SOURCE -DVERSION='"34.0.4"' -D_XOPEN_SOURCE=700 -Iext/include -I-I/nix/store/7i6hk6ldz1fiil7j5k3mqb0lx9dwwwac-lua-5.2.3/include ext/posix/sys/wait.c -o macosx/posix/sys/wait.so
true -c build-aux/config.ld .
installing
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/zwai3fb7s4km8dwz4hyill16900yf8af-lua5.2-posix-34.0.4/lib
patching script interpreter paths in /nix/store/zwai3fb7s4km8dwz4hyill16900yf8af-lua5.2-posix-34.0.4
/nix/store/zwai3fb7s4km8dwz4hyill16900yf8af-lua5.2-posix-34.0.4
```
