From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crystal: 0.23.1 -> 0.24.1
Date: Sun, 24 Dec 2017 11:48:49 +0000
Message-ID: <33029.r85439783@nixpkgs.nixlore.dev>
In-Reply-To: <33029@nixpkgs.nixlore.dev>
References: <33029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33029#pullrequestreview-85439783
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin
```
clang -fPIC    -c -o src/ext/sigfault.o src/ext/sigfault.c
ar -rcs src/ext/libcrystal.a src/ext/sigfault.o
./bin/crystal build --release  -o .build/crystal src/compiler/crystal.cr -D without_openssl -D without_zlib
[warn] kq_init: detected broken kqueue; not using.: Undefined error: 0
Assertion failed: (cast<DISubprogram>(Scope)->describes(MF->getFunction())), function getOrCreateRegularScope, file /var/cache/omnibus/src/llvm/llvm-3.9.1.src/lib/CodeGen/LexicalScopes.cpp, line 159.
/private/tmp/nix-build-crystal-0.24.1.drv-0/crystal-0.24.1/../crystal-0.24.1-2/bin/crystal: line 102: 66095 Abort trap: 6           "$INSTALL_DIR/embedded/bin/crystal" "$@"
make: *** [Makefile:118: .build/crystal] Error 134
builder for ‘/nix/store/k95kd0pbsqx2vkwk8jym9ffx9jnn07i3-crystal-0.24.1.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/r7cfh4506cmmyknnm7a7n15c3mpqhkw8-shards-0.7.2.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/k95kd0pbsqx2vkwk8jym9ffx9jnn07i3-crystal-0.24.1.drv’, ‘/nix/store/r7cfh4506cmmyknnm7a7n15c3mpqhkw8-shards-0.7.2.drv’ failed
```
