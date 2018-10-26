From: "nkaretnikov" <nkaretnikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Black window with gloss (a Haskell library) on Darwin, OpenGL not linked?
Date: Fri, 26 Oct 2018 17:06:46 +0000
Message-ID: <49168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49168
X-GitHub-Login: nkaretnikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When building a Haskell application that uses gloss inside nix-shell, a black window appears instead of an actual image.


### Steps to reproduce
* Checkout my `darwin` branch where I've tried to address this, but apparently it's not enough:
https://github.com/nkaretnikov/nixpkgs/tree/darwin
* Checkout the test repository: https://github.com/nkaretnikov/gloss-test
* Instructions for building are in `README.md`.

## Technical details
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.0.0, macOS 10.14`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.3`
 - channels(nikita): `"nixpkgs-19.03pre154715.d29947c36a7"`
 - nixpkgs: `/Users/nikita/nixpkgs`
```

I've noticed that the OpenGL framework is not being used by the executable even on my branch.

With `nix-shell`:
```
otool -L dist/build/gloss-test/gloss-test
dist/build/gloss-test/gloss-test:
        /nix/store/bq11a1r64gc0k19cc27dxgd88nvrc5i9-Libsystem-osx-10.11.6/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1226.10.1)
        /nix/store/l65irh00wjrr053mn0s7hf9h8fsr8v7h-gmp-6.1.2/lib/libgmp.10.dylib (compatibility version 14.0.0, current version 14.2.0)
        /nix/store/cj3zhbcdwldkfn5a6lfm1cs64h84zlha-libiconv-osx-10.11.6/lib/libiconv.dylib (compatibility version 7.0.0, current version 7.0.0)
```

With `cabal new-build`:
```
 otool -L dist-newstyle/build/x86_64-osx/ghc-8.2.2/gloss-test-0.1.0.0/x/gloss-test/build/gloss-test/gloss-test
dist-newstyle/build/x86_64-osx/ghc-8.2.2/gloss-test-0.1.0.0/x/gloss-test/build/gloss-test/gloss-test:
        /usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1252.50.4)
        /usr/lib/libiconv.2.dylib (compatibility version 7.0.0, current version 7.0.0)
        /System/Library/Frameworks/OpenGL.framework/Versions/A/OpenGL (compatibility version 1.0.0, current version 1.0.0)
```

I might try to track this down myself, but I'm opening this anyway in case someone knows what the issue is offhand or just wants to help.

CC: @copumpkin (Darwin), @peti (Haskell). Apologies if I'm CC'ing the wrong people!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49168
