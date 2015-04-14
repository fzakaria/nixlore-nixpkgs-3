From: "rzetterberg" <rzetterberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell-ng: Fails to link dynamic internal library for executable (nixos-unstable)
Date: Tue, 14 Apr 2015 12:55:26 +0000
Message-ID: <7379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7379
X-GitHub-Login: rzetterberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a project that defines a internal library and an executable in it's cabal file. The executable uses the internal library and has it specified in `build-depends`. I'm using the haskell-ng infrastructure to build the project on NixOS.

When I try to run the executable it cannot find the internal library .so-file. All other `libHS` shared libraries are found, but not the internal one (`dynexecpoc` is the name of the project):

```
        linux-vdso.so.1 (0x00007ffff7ffa000)
        libHSdynexecpoc-0.1.0-ghc7.8.4.so => not found
        libHStext-1.2.0.4-ghc7.8.4.so => /nix/store/inhrgg83dwxyzc5mr414nlmf7hblf452-haskell-text-1.2.0.4/lib/ghc-7.8.4/text-1.2.0.4/libHStext-1.2.0.4-ghc7.8.4.so (0x00007ffff783c000)
        libHSbytestring-0.10.4.0-ghc7.8.4.so => /nix/store/iwybjhpmfk49r9yrcssan41v9pn1z8wl-ghc-7.8.4/lib/ghc-7.8.4/bytestring-0.10.4.0/libHSbytestring-0.10.4.0-ghc7.8.4.so (0x00007ffff755d000)
        libHSdeepseq-1.3.0.2-ghc7.8.4.so => /nix/store/iwybjhpmfk49r9yrcssan41v9pn1z8wl-ghc-7.8.4/lib/ghc-7.8.4/deepseq-1.3.0.2/libHSdeepseq-1.3.0.2-ghc7.8.4.so (0x00007ffff7355000)
        libHSarray-0.5.0.0-ghc7.8.4.so => /nix/store/iwybjhpmfk49r9yrcssan41v9pn1z8wl-ghc-7.8.4/lib/ghc-7.8.4/array-0.5.0.0/libHSarray-0.5.0.0-ghc7.8.4.so (0x00007ffff70bc000)
        libHSbase-4.7.0.2-ghc7.8.4.so => /nix/store/iwybjhpmfk49r9yrcssan41v9pn1z8wl-ghc-7.8.4/lib/ghc-7.8.4/base-4.7.0.2/libHSbase-4.7.0.2-ghc7.8.4.so (0x00007ffff6746000)
        libHSinteger-gmp-0.5.1.0-ghc7.8.4.so => /nix/store/iwybjhpmfk49r9yrcssan41v9pn1z8wl-ghc-7.8.4/lib/ghc-7.8.4/integer-gmp-0.5.1.0/libHSinteger-gmp-0.5.1.0-ghc7.8.4.so (0x00007ffff652b000)
        libHSghc-prim-0.3.1.0-ghc7.8.4.so => /nix/store/iwybjhpmfk49r9yrcssan41v9pn1z8wl-ghc-7.8.4/lib/ghc-7.8.4/ghc-prim-0.3.1.0/libHSghc-prim-0.3.1.0-ghc7.8.4.so (0x00007ffff62ae000)
        libHSrts_thr-ghc7.8.4.so => /nix/store/iwybjhpmfk49r9yrcssan41v9pn1z8wl-ghc-7.8.4/lib/ghc-7.8.4/rts-1.0/libHSrts_thr-ghc7.8.4.so (0x00007ffff603f000)
        libffi.so.6 => /nix/store/iwybjhpmfk49r9yrcssan41v9pn1z8wl-ghc-7.8.4/lib/ghc-7.8.4/rts-1.0/libffi.so.6 (0x00007ffff5e32000)
        libgmp.so.10 => /nix/store/hjyc8p1scd3wz17cc7139x0sfirr8hm6-gmp-5.1.3/lib/libgmp.so.10 (0x00007fff 

...
```

I have created a minimalistic POC that displays this problem which can be found here: https://github.com/rzetterberg/dynexecpoc

For convenience:

```
git clone https://github.com/rzetterberg/dynexecpoc.git && \
    cd dynexecpoc && \
    nix-build release.nix
```

This builds the project and tries to run the executable to show that the internal library can't be found. It should produce a similar error like this:

```
/nix/store/cyxpx3jmch8pqs0dhyiwq5djigmfawwh-haskell-dynexecpoc-0.0.1/bin/dynexecpoc: error while loading shared libraries: libHSdynexecpoc-0.1.0-ghc7.8.4.so: cannot open shared object file: No such file or directory
```

Forgot to add:

```
$ nixos-version 
15.05pre58357.a869c83 (Dingo)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7379
