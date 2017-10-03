From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crystal: 0.23.0 -> 0.23.1
Date: Tue, 03 Oct 2017 18:03:31 +0000
Message-ID: <29966.c333928691@nixpkgs.nixlore.dev>
In-Reply-To: <29966@nixpkgs.nixlore.dev>
References: <29966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29966#issuecomment-333928691
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch fixes adds support for LLVM 5 but does not fix the build:
```
Using /nix/store/5l8xwhsmngm9d7ama59a1f1z3s31f52y-llvm-5.0.0/bin/llvm-config [version=5.0.0]
g++ -c  -o src/llvm/ext/llvm_ext.o src/llvm/ext/llvm_ext.cc `/nix/store/5l8xwhsmngm9d7ama59a1f1z3s31f52y-llvm-5.0.0/bin/llvm-config --cxxflags`
gcc -fPIC    -c -o src/ext/sigfault.o src/ext/sigfault.c
./bin/crystal doc src/docs_main.cr
--: 1: --: git: not found
ar -rcs src/ext/libcrystal.a src/ext/sigfault.o
./bin/crystal build --release  -o .build/crystal src/compiler/crystal.cr -D without_openssl -D without_zlib
crystal: /var/cache/omnibus/src/llvm/llvm-3.8.1.src/lib/CodeGen/LexicalScopes.cpp:160: llvm::LexicalScope* llvm::LexicalScopes::getOrCreateRegularScope(const llvm::DILocalScope*): Assertion `cast<DISubprogram>(Scope)->describes(MF->getFunction())' failed.
/place/vartmp/nix-build-crystal-0.23.1-3.drv-0/crystal-0.23.1/../crystal-0.23.1-3/bin/crystal: line 102: 272951 Aborted                 "$INSTALL_DIR/embedded/bin/crystal" "$@"
make: *** [Makefile:115: .build/crystal] Error 134
```
