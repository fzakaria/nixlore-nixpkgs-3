From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build fails with 8GB space on /tmp - No space left on device
Date: Sat, 22 May 2021 17:48:53 +0000
Message-ID: <54707.c846442023@nixpkgs.nixlore.dev>
In-Reply-To: <54707@nixpkgs.nixlore.dev>
References: <54707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54707#issuecomment-846442023
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
g++ -c -pipe -O2 -std=c++1z -fvisibility=hidden -fvisibility-inlines-hidden -fno-exceptions -Wall -Wextra -Wvla -Wdate-time -Wshift-overflow=2 -Wduplicated-cond -Wno-stringop-overflow -Wno-format-overflow -D_REENTRANT -fPIC -DQT_NO_LINKED_LIST -DQT_NO_JAVA_STYLE_ITERATORS -DQT_DEPRECATED_WARNINGS -DQT_NO_NARROWING_CONVERSIONS_IN_CONNECT -DQT_NO_EXCEPTIONS -D_LARGEFILE64_SOURCE -D_LARGEFILE_SOURCE -DQT_NO_DEBUG -DQT_PLUGIN -DQT_NETWORK_LIB -DQT_DBUS_LIB -DQT_CORE_LIB -I. -I../../../../include/QtNetwork/5.15.2 -I../../../../include/QtNetwork/5.15.2/QtNetwork -I../../../../include/QtCore/5.15.2 -I../../../../include/QtCore/5.15.2/QtCore -I../../../../include -I../../../../include/QtNetwork -I../../../../include/QtDBus -I../../../../include/QtCore -I.moc -I/nix/store/am3dsgzyqm904n4l7jvf1laj5nmirf92-icu4c-68.2-dev/include -I/nix/store/dzh9ikjl7cybjbdn7jmdlx9kj466rqqp-zlib-1.2.11-dev/include -I/nix/store/3fqa135a3z30nkn8ibl2s517al8p5aiv-libjpeg-turbo-2.0.6-dev/include -I/nix/store/a8jjncyjbp99iskjhxksa0sdahyfjbqz-harfbuzz-2.8.0-dev/include -I/nix/store/3hn7ib1w1frmp1m062w9maw596fa6f6b-openssl-1.1.1k-dev/include -I/nix/store/8hgmgibwipsh2ds4gfgl2rrdhx7kgxmb-libX11-1.7.0/include -I/nix/store/hsvlpwb1bnx09x97rqzpk3n02j8psapz-libXext-1.3.4/include -I/nix/store/xmqvb6sv5l1d829g66kcrnxjqjy8hnb1-libXrender-0.9.10/include -I/nix/store/8sk035v2pxg6hjp9cx4dsd2wncnzns24-cups-2.3.3-dev/include -I/nix/store/37dwzcg8b95icnnx9vajdxm7m6s0ircc-mariadb-connector-c-3.1.8/include -I../../../../mkspecs/linux-g++ -o .obj/main.o main.cpp
  CC [M]  drivers/atm/uPD98402.o
  CC [M]  drivers/uio/uio_dmem_genirq.o
  CC [M]  drivers/vfio/pci/vfio_pci_rdwr.o
  CC [M]  drivers/staging/wfx/fwio.o
  CC [M]  drivers/pcmcia/pcmcia_resource.o
  CC [M]  drivers/block/aoe/aoedev.o
  CC [M]  drivers/uio/uio_aec.o
  CC [M]  drivers/atm/nicstar.o
  CC [M]  drivers/vfio/pci/vfio_pci_config.o
  CC [M]  drivers/uio/uio_sercos3.o
  CC [M]  drivers/pcmcia/cistpl.o
  CC [M]  drivers/staging/wfx/hif_tx_mib.o
  CC [M]  drivers/block/aoe/aoemain.o
  CC [M]  drivers/uio/uio_pci_generic.o
  CC [M]  drivers/vfio/pci/vfio_pci_igd.o
/nix/store/k934q7j0zpxl7311kgklb4jcsyijqjrn-binutils-2.35.1/bin/ld: final link failed: No space left on device
../../gcc-10.2.0/gcc/convert.c:1133:1: fatal error: error writing to /build/ccnbG7zw.s: No space left on device
 1133 | }
      | ^
compilation terminated.
make[3]: *** [Makefile:1117: convert.o] Error 1
make[3]: *** Waiting for unfinished jobs....
collect2: error: ld returned 1 exit status
make[2]: *** [tools/llvm-shlib/CMakeFiles/LLVM.dir/build.make:296: lib/libLLVM-7.1.so] Error 1
make[1]: *** [CMakeFiles/Makefile2:24890: tools/llvm-shlib/CMakeFiles/LLVM.dir/all] Error 2
make: *** [Makefile:171: all] Error 2
error: builder for '/nix/store/j3s3pylmmvsz4pig84d246x38z8s7z73-llvm-7.1.0.drv' failed with exit code 2
error: 1 dependencies of derivation '/nix/store/k8rd99n5m9hl1fkwgxafs7i5qk2nfmlp-darktable-3.4.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jd4w7lvssx74vlmvjx7shy2nqh0i8hhf-spidermonkey-68.10.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4ggn71pm07zsi3qdmqrbmxdwzia2kq4i-libproxy-0.4.17.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wh43jlpr9v9w87qil302m6gml8hk8psk-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2ar92z06ir62q7fsxlq7hn1mn49ija1w-nixos-system-gaming-21.05pre289526.7a1fbc38a4b.drv' failed to build
```

llvm needs more than 15 GB
