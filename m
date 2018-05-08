From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init bulletml and rrootage
Date: Tue, 08 May 2018 07:44:24 +0000
Message-ID: <35482.c387314759@nixpkgs.nixlore.dev>
In-Reply-To: <35482@nixpkgs.nixlore.dev>
References: <35482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35482#issuecomment-387314759
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35482&attempt_id=8602aeee-80c4-4229-8f85-6f0baac35aeb)

Attempted: bulletml, rrootage

Partial log (click to expand)
```
tinyxmlparser.cpp:(.text._ZN13TiXmlDocumentD0Ev[_ZN13TiXmlDocumentD5Ev]+0x36): undefined reference to `operator delete(void*, unsigned long)'
tinyxmlparser.o:(.data.rel.ro._ZTI10TiXmlCData[_ZTI10TiXmlCData]+0x0): undefined reference to `vtable for __cxxabiv1::__si_class_type_info'
tinyxmlparser.o:(.data.rel.ro._ZTI13TiXmlDocument[_ZTI13TiXmlDocument]+0x0): undefined reference to `vtable for __cxxabiv1::__si_class_type_info'
make[1]: *** [Makefile:101: xmltest] Error 1
make[1]: Leaving directory '/build/bulletml/src/tinyxml'
make: *** [Makefile:33: tinyxml/tinyxml.o] Error 2
make: Leaving directory '/build/bulletml/src'
builder for '/nix/store/xcx1lpha6ic1f1c0sr168dcvpnxik7dr-bulletml-0.0.6.drv' failed with exit code 2
cannot build derivation '/nix/store/syslj2p3jchw330dr85z84zlw43aw690-rrootage-0.23a.drv': 1 dependencies couldn't be built
error: build of '/nix/store/syslj2p3jchw330dr85z84zlw43aw690-rrootage-0.23a.drv', '/nix/store/xcx1lpha6ic1f1c0sr168dcvpnxik7dr-bulletml-0.0.6.drv' failed
```
