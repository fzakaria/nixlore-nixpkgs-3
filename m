From: "kuznero" <kuznero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `dockerTools.pullImage` fails to pull image when behind corporate proxy
Date: Tue, 19 Sep 2017 18:54:32 +0000
Message-ID: <29271.c330636626@nixpkgs.nixlore.dev>
In-Reply-To: <29271@nixpkgs.nixlore.dev>
References: <29271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29271#issuecomment-330636626
X-GitHub-Login: kuznero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nlewo @domenkozar This is what I get now with the change committed into 17.09:
```
these derivations will be built:
  /nix/store/d5g19b2mamca2ybiq4914py6fh9mzcsd-monitor-lib-0.0.1.0.drv
  /nix/store/b4n9rkp3d145rnnd7qc01jv2z1xcbkyb-docker-layer-monitor.drv
  /nix/store/639jzjk5k4h2nf3s3f5qxpb2kyhfa5cx-runtime-deps.drv
  /nix/store/az0g57crd3qf4q8a5s5nl44jfvm03bi3-docker-image-monitor.tar.gz.drv
building path(s) ‘/nix/store/jsz7ch06llxfwrqbbaswd7kmkham8phl-monitor-lib-0.0.1.0’
setupCompilerEnvironmentPhase
Build with /nix/store/2k41x977yhbz6nrwznxr14j1i8v29wxf-ghc-8.2.1.
unpacking sources
unpacking source archive /nix/store/7xdcavk6fky6d3ld6jw75l1dg151dvb0-monitor
source root is monitor
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-monitor-lib-0.0.1.0.drv-0/package.conf.d -j1 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /tmp/nix-build-monitor-lib-0.0.1.0.drv-0/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/jsz7ch06llxfwrqbbaswd7kmkham8phl-monitor-lib-0.0.1.0 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --with-gcc=gcc --package-db=/tmp/nix-build-monitor-lib-0.0.1.0.drv-0/package.conf.d --ghc-option=-j1 --disable-split-objs --disable-library-profiling --disable-profiling --enable-shared --disable-coverage --enable-library-vanilla --disable-executable-dynamic --disable-tests --ghc-option=-split-sections
Configuring monitor-lib-0.0.1.0...
Dependency aeson >=1.1.2.0 && <1.2: using aeson-1.1.2.0
Dependency base >=4.10 && <5: using base-4.10.0.0
Dependency filemanip >=0.3.6.3 && <0.4: using filemanip-0.3.6.3
Dependency filepath >=1.4.1.2 && <1.5: using filepath-1.4.1.2
Dependency monitor-lib -any: using monitor-lib-0.0.1.0
Dependency optparse-applicative >=0.13.2.0 && <0.14: using
optparse-applicative-0.13.2.0
Dependency process >=1.6.1.0 && <1.7: using process-1.6.1.0
Dependency scotty >=0.11.0 && <0.12: using scotty-0.11.0
Dependency text >=1.2.2.2 && <1.3: using text-1.2.2.2
Dependency time >=1.8.0.2 && <1.9: using time-1.8.0.2
Dependency timeit >=1.0.0.0 && <2.0.0.0: using timeit-1.0.0.0
Dependency wai-cors >=0.2.5 && <0.3: using wai-cors-0.2.5
Dependency wai-extra >=3.0.20.0 && <3.1: using wai-extra-3.0.20.0
Dependency wai-middleware-static >=0.8.1 && <0.9: using
wai-middleware-static-0.8.1
Source component graph:
    component lib
    component exe:monitor dependency lib
Configured component graph:
    component monitor-lib-0.0.1.0-7gMm6Ut4YIqBmwzO6Y5xmX
        include base-4.10.0.0
        include aeson-1.1.2.0-GbHCdLDahN2Is3ZqiKEEBb
        include filemanip-0.3.6.3-HRazNawHUwUFMqg3mdq5t4
        include filepath-1.4.1.2
        include process-1.6.1.0
        include time-1.8.0.2
        include timeit-1.0.0.0-BEJd2JotuuhJN1dKbREbw8
    component monitor-lib-0.0.1.0-LfWgDkibJes4SOiuD4A9H3-monitor
        include base-4.10.0.0
        include monitor-lib-0.0.1.0-7gMm6Ut4YIqBmwzO6Y5xmX
        include wai-cors-0.2.5-CLSrMDDe5ft4HahEhYbyKZ
        include wai-extra-3.0.20.0-HVgKg4rgXZkFTIQ2sUfYG4
        include wai-middleware-static-0.8.1-HAzbt6Kj30ECPmHcpfVmc3
        include scotty-0.11.0-DusBPMXinvoCpOMc1Ok0ar
        include text-1.2.2.2-5RuPYjcevF59B6YENNKuiP
        include time-1.8.0.2
        include optparse-applicative-0.13.2.0-TpuPGTDFif6m1fGXMdCbP
Linked component graph:
    unit monitor-lib-0.0.1.0-7gMm6Ut4YIqBmwzO6Y5xmX
        include base-4.10.0.0
        include aeson-1.1.2.0-GbHCdLDahN2Is3ZqiKEEBb
        include filemanip-0.3.6.3-HRazNawHUwUFMqg3mdq5t4
        include filepath-1.4.1.2
        include process-1.6.1.0
        include time-1.8.0.2
        include timeit-1.0.0.0-BEJd2JotuuhJN1dKbREbw8
        Monitor=monitor-lib-0.0.1.0-7gMm6Ut4YIqBmwzO6Y5xmX:Monitor,Monitor.Engine=monitor-lib-0.0.1.0-7gMm6Ut4YIqBmwzO6Y5xmX:Monitor.Engine,Monitor.Models=monitor-lib-0.0.1.0-7gMm6Ut4YIqBmwzO6Y5xmX:Monitor.Models
    unit monitor-lib-0.0.1.0-LfWgDkibJes4SOiuD4A9H3-monitor
        include base-4.10.0.0
        include monitor-lib-0.0.1.0-7gMm6Ut4YIqBmwzO6Y5xmX
        include wai-cors-0.2.5-CLSrMDDe5ft4HahEhYbyKZ
        include wai-extra-3.0.20.0-HVgKg4rgXZkFTIQ2sUfYG4
        include wai-middleware-static-0.8.1-HAzbt6Kj30ECPmHcpfVmc3
        include scotty-0.11.0-DusBPMXinvoCpOMc1Ok0ar
        include text-1.2.2.2-5RuPYjcevF59B6YENNKuiP
        include time-1.8.0.2
        include optparse-applicative-0.13.2.0-TpuPGTDFif6m1fGXMdCbP
Ready component graph:
    definite monitor-lib-0.0.1.0-7gMm6Ut4YIqBmwzO6Y5xmX
        depends base-4.10.0.0
        depends aeson-1.1.2.0-GbHCdLDahN2Is3ZqiKEEBb
        depends filemanip-0.3.6.3-HRazNawHUwUFMqg3mdq5t4
        depends filepath-1.4.1.2
        depends process-1.6.1.0
        depends time-1.8.0.2
        depends timeit-1.0.0.0-BEJd2JotuuhJN1dKbREbw8
    definite monitor-lib-0.0.1.0-LfWgDkibJes4SOiuD4A9H3-monitor
        depends base-4.10.0.0
        depends monitor-lib-0.0.1.0-7gMm6Ut4YIqBmwzO6Y5xmX
        depends wai-cors-0.2.5-CLSrMDDe5ft4HahEhYbyKZ
        depends wai-extra-3.0.20.0-HVgKg4rgXZkFTIQ2sUfYG4
        depends wai-middleware-static-0.8.1-HAzbt6Kj30ECPmHcpfVmc3
        depends scotty-0.11.0-DusBPMXinvoCpOMc1Ok0ar
        depends text-1.2.2.2-5RuPYjcevF59B6YENNKuiP
        depends time-1.8.0.2
        depends optparse-applicative-0.13.2.0-TpuPGTDFif6m1fGXMdCbP
Using Cabal-2.0.0.2 compiled by ghc-8.2
Using compiler: ghc-8.2.1
Using install prefix:
/nix/store/jsz7ch06llxfwrqbbaswd7kmkham8phl-monitor-lib-0.0.1.0
Executables installed in:
/nix/store/jsz7ch06llxfwrqbbaswd7kmkham8phl-monitor-lib-0.0.1.0/bin
Libraries installed in:
/nix/store/jsz7ch06llxfwrqbbaswd7kmkham8phl-monitor-lib-0.0.1.0/lib/ghc-8.2.1/monitor-lib-0.0.1.0
Dynamic Libraries installed in:
/nix/store/jsz7ch06llxfwrqbbaswd7kmkham8phl-monitor-lib-0.0.1.0/lib/ghc-8.2.1/x86_64-linux-ghc-8.2.1
Private executables installed in:
/nix/store/jsz7ch06llxfwrqbbaswd7kmkham8phl-monitor-lib-0.0.1.0/libexec/x86_64-linux-ghc-8.2.1/monitor-lib-0.0.1.0
Data files installed in:
/nix/store/jsz7ch06llxfwrqbbaswd7kmkham8phl-monitor-lib-0.0.1.0/share/x86_64-linux-ghc-8.2.1/monitor-lib-0.0.1.0
Documentation installed in:
/nix/store/jsz7ch06llxfwrqbbaswd7kmkham8phl-monitor-lib-0.0.1.0/share/doc/x86_64-linux-ghc-8.2.1/monitor-lib-0.0.1.0
Configuration files installed in:
/nix/store/jsz7ch06llxfwrqbbaswd7kmkham8phl-monitor-lib-0.0.1.0/etc
No alex found
Using ar found on system at:
/nix/store/4vg5q2pdwl0hacsk9q484ri3qj5kx16s-binutils-2.28.1/bin/ar
No c2hs found
No cpphs found
No doctest found
Using gcc version 6.4.0 given by user at:
/nix/store/3cjndrsgy200i6cgpkz02nwk891v48jd-gcc-wrapper-6.4.0/bin/gcc
Using ghc version 8.2.1 found on system at:
/nix/store/2k41x977yhbz6nrwznxr14j1i8v29wxf-ghc-8.2.1/bin/ghc
Using ghc-pkg version 8.2.1 found on system at:
/nix/store/2k41x977yhbz6nrwznxr14j1i8v29wxf-ghc-8.2.1/bin/ghc-pkg
No ghcjs found
No ghcjs-pkg found
No greencard found
Using haddock version 2.18.1 found on system at:
/nix/store/2k41x977yhbz6nrwznxr14j1i8v29wxf-ghc-8.2.1/bin/haddock
No happy found
Using haskell-suite found on system at: haskell-suite-dummy-location
Using haskell-suite-pkg found on system at: haskell-suite-pkg-dummy-location
No hmake found
Using hpc version 0.67 found on system at:
/nix/store/2k41x977yhbz6nrwznxr14j1i8v29wxf-ghc-8.2.1/bin/hpc
Using hsc2hs version 0.68.2 found on system at:
/nix/store/2k41x977yhbz6nrwznxr14j1i8v29wxf-ghc-8.2.1/bin/hsc2hs
No hscolour found
No jhc found
Using ld found on system at:
/nix/store/3cjndrsgy200i6cgpkz02nwk891v48jd-gcc-wrapper-6.4.0/bin/ld.gold
No lhc found
No lhc-pkg found
No pkg-config found
Using runghc version 8.2.1 found on system at:
/nix/store/2k41x977yhbz6nrwznxr14j1i8v29wxf-ghc-8.2.1/bin/runghc
Using strip version 2.28 found on system at:
/nix/store/4vg5q2pdwl0hacsk9q484ri3qj5kx16s-binutils-2.28.1/bin/strip
Using tar found on system at:
/nix/store/8drd14bc6fnd1snqis13n9gr8wmn32dc-gnutar-1.29/bin/tar
No uhc found
building
Preprocessing library for monitor-lib-0.0.1.0..
Building library for monitor-lib-0.0.1.0..
[1 of 6] Compiling Helpers          ( src/Helpers.hs, dist/build/Helpers.o )
[2 of 6] Compiling Monitor.Models   ( src/Monitor/Models.hs, dist/build/Monitor/Models.o )
[3 of 6] Compiling Monitor.Engine.Models ( src/Monitor/Engine/Models.hs, dist/build/Monitor/Engine/Models.o )
[4 of 6] Compiling Monitor.Engine.Internal ( src/Monitor/Engine/Internal.hs, dist/build/Monitor/Engine/Internal.o )
[5 of 6] Compiling Monitor.Engine   ( src/Monitor/Engine.hs, dist/build/Monitor/Engine.o )
[6 of 6] Compiling Monitor          ( src/Monitor.hs, dist/build/Monitor.o )
Preprocessing executable 'monitor' for monitor-lib-0.0.1.0..
Building executable 'monitor' for monitor-lib-0.0.1.0..
[1 of 2] Compiling EngineOptionsParser ( app/EngineOptionsParser.hs, dist/build/monitor/monitor-tmp/EngineOptionsParser.o )
[2 of 2] Compiling Main             ( app/Main.hs, dist/build/monitor/monitor-tmp/Main.o )
Linking dist/build/monitor/monitor ...
haddockPhase
installing
Installing library in /nix/store/jsz7ch06llxfwrqbbaswd7kmkham8phl-monitor-lib-0.0.1.0/lib/ghc-8.2.1/monitor-lib-0.0.1.0
Installing executable monitor in /nix/store/jsz7ch06llxfwrqbbaswd7kmkham8phl-monitor-lib-0.0.1.0/bin
Warning: The directory
/nix/store/jsz7ch06llxfwrqbbaswd7kmkham8phl-monitor-lib-0.0.1.0/bin is not in
the system search path.
Registering library for monitor-lib-0.0.1.0..
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jsz7ch06llxfwrqbbaswd7kmkham8phl-monitor-lib-0.0.1.0
shrinking /nix/store/jsz7ch06llxfwrqbbaswd7kmkham8phl-monitor-lib-0.0.1.0/lib/ghc-8.2.1/x86_64-linux-ghc-8.2.1/libHSmonitor-lib-0.0.1.0-7gMm6Ut4YIqBmwzO6Y5xmX-ghc8.2.1.so
shrinking /nix/store/jsz7ch06llxfwrqbbaswd7kmkham8phl-monitor-lib-0.0.1.0/bin/monitor
stripping (with flags -S) in /nix/store/jsz7ch06llxfwrqbbaswd7kmkham8phl-monitor-lib-0.0.1.0/lib  /nix/store/jsz7ch06llxfwrqbbaswd7kmkham8phl-monitor-lib-0.0.1.0/bin 
patching script interpreter paths in /nix/store/jsz7ch06llxfwrqbbaswd7kmkham8phl-monitor-lib-0.0.1.0
checking for references to /tmp/nix-build-monitor-lib-0.0.1.0.drv-0 in /nix/store/jsz7ch06llxfwrqbbaswd7kmkham8phl-monitor-lib-0.0.1.0...
building path(s) ‘/nix/store/fhmkrmgv4l5dz2dlia26pgqj53zx3g0d-docker-layer-monitor’
Adding contents...
Adding /nix/store/li1r4j6526vy84f8qg1ydfryp55xxxh1-bash-4.4-p12
Adding /nix/store/rr7ng964frgq0qdmrnh59p1vihxkcr8z-checks
Adding /nix/store/g6bzbxan7z1s2rfkhz12fcnfy1dmqmhh-coreutils-8.28
Adding /nix/store/jcgq450ah9rgyv2c717lqs2vl4q68mjl-curl-7.55.1-bin
Adding /nix/store/1pcyvv83gsyjj33npx33llzsv10qgv8f-docker-17.06.2-ce
Adding /nix/store/1mz1bdp2f26bawlldbzaj43frfp7cnxh-gawk-4.1.4
Adding /nix/store/jshi9bff0ha6scxkndhl1i6kbmmfxxxz-gnugrep-3.1
Adding /nix/store/03g1ack3mbfbcjd6szi048p5y4x8zarm-gnused-4.4
Adding /nix/store/zslql7m7z5cc0sdy6x3y11pi2k4r5vfp-jq-1.5
Adding /nix/store/jsz7ch06llxfwrqbbaswd7kmkham8phl-monitor-lib-0.0.1.0
Adding /nix/store/ci8c6vby41cv4khgybwxcixw0j6w1lky-static
Adding /nix/store/4r87994zd5r35ikns40zr6xq9b8idrkg-init
Packing layer...
Computing layer checksum...
Finished building layer 'monitor'
building path(s) ‘/nix/store/9c74ljz2g7s77kawmnf5zjv58xq9wy85-runtime-deps’
building path(s) ‘/nix/store/wy2bz2n00xan2xnc543rf97jba1rxpcd-docker-image-monitor.tar.gz’
Unpacking base image...
/tmp/nix-build-docker-image-monitor.tar.gz.drv-0/.attr-0: line 24: image/repositories: No such file or directory
builder for ‘/nix/store/az0g57crd3qf4q8a5s5nl44jfvm03bi3-docker-image-monitor.tar.gz.drv’ failed with exit code 1
error: build of ‘/nix/store/az0g57crd3qf4q8a5s5nl44jfvm03bi3-docker-image-monitor.tar.gz.drv’ failed
```
It seems that now it is downloading the image correctly, but fails further with: `/tmp/nix-build-docker-image-monitor.tar.gz.drv-0/.attr-0: line 24: image/repositories: No such file or directory`. Not sure if it is me doing something wrong or the fix does not completely work.

GitHub [repository](https://github.com/kuznero/monitor/tree/267ae50d881b700a557fd8e10b0b992e1bea5e7e) to reproduce on.
