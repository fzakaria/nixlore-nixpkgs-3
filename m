From: "akru" <akru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hmatrix: broken libgfortran linkage
Date: Tue, 02 Jan 2018 23:34:32 +0000
Message-ID: <30867.c354903952@nixpkgs.nixlore.dev>
In-Reply-To: <30867@nixpkgs.nixlore.dev>
References: <30867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30867#issuecomment-354903952
X-GitHub-Login: akru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. `stack new foo`

stack.yaml
```
+nix:
+  packages: [ blas liblapack ]
```

foo.cabal
```
+     hmatrix
```

2. `stack build`

```
akru@krakov ~/devel/foo $ ldd .stack-work/install/x86_64-linux-nix/lts-10.2/8.2.2/lib/x86_64-linux-ghc-8.2.2/libHSfoo-0.1.0.0-CTCRiTYOB3j81v1wLDBJbt-ghc8.2.2.so                                                                                                     

        libHSstorable-complex-0.2.2-4WEqCO29MfMHlD0g6H5VIw-ghc8.2.2.so => /home/akru/.stack/snapshots/x86_64-linux-nix/lts-10.2/8.2.2/lib/x86_64-linux-ghc-8.2.2/libHSstorable-complex-0.2.2-4WEqCO29MfMHlD0g6H5VIw-ghc8.2.2.so (0x00007f2479fe6000)
        libHSsplit-0.2.3.2-7cayvoeRj5XIrIBUB58mMy-ghc8.2.2.so => /home/akru/.stack/snapshots/x86_64-linux-nix/lts-10.2/8.2.2/lib/x86_64-linux-ghc-8.2.2/libHSsplit-0.2.3.2-7cayvoeRj5XIrIBUB58mMy-ghc8.2.2.so (0x00007f2479dcd000)
        libHSrandom-1.1-LLUGZ7T9DqQ5vN0Jbcd0We-ghc8.2.2.so => /home/akru/.stack/snapshots/x86_64-linux-nix/lts-10.2/8.2.2/lib/x86_64-linux-ghc-8.2.2/libHSrandom-1.1-LLUGZ7T9DqQ5vN0Jbcd0We-ghc8.2.2.so (0x00007f2479b6b000)
        libHStime-1.8.0.2-ghc8.2.2.so => /nix/store/sr6pskh0xl1xm035p473scq2ac0bggci-ghc-8.2.2/lib/ghc-8.2.2/time-1.8.0.2/libHStime-1.8.0.2-ghc8.2.2.so (0x00007f247986e000)
        libHSbinary-0.8.5.1-ghc8.2.2.so => /nix/store/sr6pskh0xl1xm035p473scq2ac0bggci-ghc-8.2.2/lib/ghc-8.2.2/binary-0.8.5.1/libHSbinary-0.8.5.1-ghc8.2.2.so (0x00007f24795ca000)
        libHScontainers-0.5.10.2-ghc8.2.2.so => /nix/store/sr6pskh0xl1xm035p473scq2ac0bggci-ghc-8.2.2/lib/ghc-8.2.2/containers-0.5.10.2/libHScontainers-0.5.10.2-ghc8.2.2.so (0x00007f24790ec000)
        libHSbytestring-0.10.8.2-ghc8.2.2.so => /nix/store/sr6pskh0xl1xm035p473scq2ac0bggci-ghc-8.2.2/lib/ghc-8.2.2/bytestring-0.10.8.2/libHSbytestring-0.10.8.2-ghc8.2.2.so (0x00007f2478df8000)
        libHSdeepseq-1.4.3.0-ghc8.2.2.so => /nix/store/sr6pskh0xl1xm035p473scq2ac0bggci-ghc-8.2.2/lib/ghc-8.2.2/deepseq-1.4.3.0/libHSdeepseq-1.4.3.0-ghc8.2.2.so (0x00007f2478bdf000)
        libHSarray-0.5.2.0-ghc8.2.2.so => /nix/store/sr6pskh0xl1xm035p473scq2ac0bggci-ghc-8.2.2/lib/ghc-8.2.2/array-0.5.2.0/libHSarray-0.5.2.0-ghc8.2.2.so (0x00007f247895b000)
        libHSbase-4.10.1.0-ghc8.2.2.so => /nix/store/sr6pskh0xl1xm035p473scq2ac0bggci-ghc-8.2.2/lib/ghc-8.2.2/base-4.10.1.0/libHSbase-4.10.1.0-ghc8.2.2.so (0x00007f2477d94000)
        libHSinteger-gmp-1.0.1.0-ghc8.2.2.so => /nix/store/sr6pskh0xl1xm035p473scq2ac0bggci-ghc-8.2.2/lib/ghc-8.2.2/integer-gmp-1.0.1.0/libHSinteger-gmp-1.0.1.0-ghc8.2.2.so (0x00007f2477b59000)
        libHSghc-prim-0.5.1.1-ghc8.2.2.so => /nix/store/sr6pskh0xl1xm035p473scq2ac0bggci-ghc-8.2.2/lib/ghc-8.2.2/ghc-prim-0.5.1.1/libHSghc-prim-0.5.1.1-ghc8.2.2.so (0x00007f24774bd000)
        libblas.so => /nix/store/d86l8zyls7immy3hq9sydjxl28b797v4-blas-3.7.1/lib/libblas.so (0x00007f2477267000)
        libgmp.so.10 => /nix/store/2p7a3yb6hilmjch90p3bw56shn76a0h5-gmp-6.1.2/lib/libgmp.so.10 (0x00007f2476fd4000)
        libc.so.6 => /nix/store/glb7dzs11di2cl66rsi8f49wraaj0pqd-glibc-2.26-75/lib/libc.so.6 (0x00007f2476c21000)
        /nix/store/glb7dzs11di2cl66rsi8f49wraaj0pqd-glibc-2.26-75/lib64/ld-linux-x86-64.so.2 (0x00007f247baec000)
        libgfortran.so.3 => not found
        libgfortran.so.3 => /nix/store/bk86fm18kp3c0mr89vvjls9r3v0g0irz-gfortran-6.4.0-lib/lib/libgfortran.so.3 (0x00007f24768fc000)
        libgcc_s.so.1 => /nix/store/glb7dzs11di2cl66rsi8f49wraaj0pqd-glibc-2.26-75/lib/libgcc_s.so.1 (0x00007f24766e6000)
        libquadmath.so.0 => /nix/store/bk86fm18kp3c0mr89vvjls9r3v0g0irz-gfortran-6.4.0-lib/lib/libquadmath.so.0 (0x00007f24764a7000) 
```
