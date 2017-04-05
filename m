From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Linker errors when using base32-bytestring and bits-extras haskell packages on 17.03?
Date: Wed, 05 Apr 2017 11:07:26 +0000
Message-ID: <24647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24647
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

An attempt to build a haskell executable that depends on base32-bytestring package produces errors at link time. bits-extras is dependency of base32-bytestring.

```
[1 of 1] Compiling Main             ( src/Main.hs, dist/build/otp-auth/otp-auth-tmp/Main.dyn_o )
Linking dist/build/otp-auth/otp-auth ...
/nix/store/xqfxsfg8gv3hfa6j2qlph217lang3w3x-bits-extras-0.1.3/lib/ghc-8.0.1/bits-extras-0.1.3/libHSbits-extras-0.1.3-7RSnu0oPmLxH5juBi1Jmgs-ghc8.0.1.so: undefined reference to `popcountll'
/nix/store/xqfxsfg8gv3hfa6j2qlph217lang3w3x-bits-extras-0.1.3/lib/ghc-8.0.1/bits-extras-0.1.3/libHSbits-extras-0.1.3-7RSnu0oPmLxH5juBi1Jmgs-ghc8.0.1.so: undefined reference to `ctzl'
/nix/store/algfskw3p9cf36jc18zd3y17sgk9dm96-base32-bytestring-0.2.1.0/lib/ghc-8.0.1/base32-bytestring-0.2.1.0/libHSbase32-bytestring-0.2.1.0-3EHiASbWOSL28I6mxbBwBg-ghc8.0.1.so: undefined reference to `bswap32'
/nix/store/xqfxsfg8gv3hfa6j2qlph217lang3w3x-bits-extras-0.1.3/lib/ghc-8.0.1/bits-extras-0.1.3/libHSbits-extras-0.1.3-7RSnu0oPmLxH5juBi1Jmgs-ghc8.0.1.so: undefined reference to `popcount'
/nix/store/xqfxsfg8gv3hfa6j2qlph217lang3w3x-bits-extras-0.1.3/lib/ghc-8.0.1/bits-extras-0.1.3/libHSbits-extras-0.1.3-7RSnu0oPmLxH5juBi1Jmgs-ghc8.0.1.so: undefined reference to `ctz'
/nix/store/xqfxsfg8gv3hfa6j2qlph217lang3w3x-bits-extras-0.1.3/lib/ghc-8.0.1/bits-extras-0.1.3/libHSbits-extras-0.1.3-7RSnu0oPmLxH5juBi1Jmgs-ghc8.0.1.so: undefined reference to `clzl'
/nix/store/xqfxsfg8gv3hfa6j2qlph217lang3w3x-bits-extras-0.1.3/lib/ghc-8.0.1/bits-extras-0.1.3/libHSbits-extras-0.1.3-7RSnu0oPmLxH5juBi1Jmgs-ghc8.0.1.so: undefined reference to `ctzll'
/nix/store/algfskw3p9cf36jc18zd3y17sgk9dm96-base32-bytestring-0.2.1.0/lib/ghc-8.0.1/base32-bytestring-0.2.1.0/libHSbase32-bytestring-0.2.1.0-3EHiASbWOSL28I6mxbBwBg-ghc8.0.1.so: undefined reference to `bswap64'
/nix/store/xqfxsfg8gv3hfa6j2qlph217lang3w3x-bits-extras-0.1.3/lib/ghc-8.0.1/bits-extras-0.1.3/libHSbits-extras-0.1.3-7RSnu0oPmLxH5juBi1Jmgs-ghc8.0.1.so: undefined reference to `parityl'
/nix/store/xqfxsfg8gv3hfa6j2qlph217lang3w3x-bits-extras-0.1.3/lib/ghc-8.0.1/bits-extras-0.1.3/libHSbits-extras-0.1.3-7RSnu0oPmLxH5juBi1Jmgs-ghc8.0.1.so: undefined reference to `popcountl'
/nix/store/xqfxsfg8gv3hfa6j2qlph217lang3w3x-bits-extras-0.1.3/lib/ghc-8.0.1/bits-extras-0.1.3/libHSbits-extras-0.1.3-7RSnu0oPmLxH5juBi1Jmgs-ghc8.0.1.so: undefined reference to `clz'
/nix/store/xqfxsfg8gv3hfa6j2qlph217lang3w3x-bits-extras-0.1.3/lib/ghc-8.0.1/bits-extras-0.1.3/libHSbits-extras-0.1.3-7RSnu0oPmLxH5juBi1Jmgs-ghc8.0.1.so: undefined reference to `parityll'
/nix/store/xqfxsfg8gv3hfa6j2qlph217lang3w3x-bits-extras-0.1.3/lib/ghc-8.0.1/bits-extras-0.1.3/libHSbits-extras-0.1.3-7RSnu0oPmLxH5juBi1Jmgs-ghc8.0.1.so: undefined reference to `parity'
/nix/store/xqfxsfg8gv3hfa6j2qlph217lang3w3x-bits-extras-0.1.3/lib/ghc-8.0.1/bits-extras-0.1.3/libHSbits-extras-0.1.3-7RSnu0oPmLxH5juBi1Jmgs-ghc8.0.1.so: undefined reference to `clzll'
collect2: error: ld returned 1 exit status
`cc' failed in phase `Linker'. (Exit code: 1)
builder for ‘/nix/store/iy50cxk4bjf03d9qlrwxrcrk9arm663q-otp-auth-0.0.1.drv’ failed with exit code 1
error: build of ‘/nix/store/iy50cxk4bjf03d9qlrwxrcrk9arm663q-otp-auth-0.0.1.drv’ failed
```

### Steps to reproduce

```
$ git clone https://github.com/pbogdan/otp-auth.git
$ cd otp-auth
$ nix-build
```

## Technical details

* System: 17.03.git.9dae365 (Gorilla)
* Nix version: nix-env (Nix) 1.11.8
* Nixpkgs version: 17.03.git.9dae36581b

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24647
