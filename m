From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init bulletml and rrootage
Date: Tue, 08 May 2018 07:44:34 +0000
Message-ID: <35482.c387314786@nixpkgs.nixlore.dev>
In-Reply-To: <35482@nixpkgs.nixlore.dev>
References: <35482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35482#issuecomment-387314786
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35482&attempt_id=861fe502-0921-479e-8776-1be6de6361da)

Attempted: bulletml, rrootage

Partial log (click to expand)
```
tinyxmlparser.cpp:(.text._ZN13TiXmlDocumentD0Ev[_ZN13TiXmlDocumentD5Ev]+0x4c): undefined reference to `operator delete(void*, unsigned long)'
tinyxmlparser.o:(.data.rel.ro._ZTI10TiXmlCData[_ZTI10TiXmlCData]+0x0): undefined reference to `vtable for __cxxabiv1::__si_class_type_info'
tinyxmlparser.o:(.data.rel.ro._ZTI13TiXmlDocument[_ZTI13TiXmlDocument]+0x0): undefined reference to `vtable for __cxxabiv1::__si_class_type_info'
make[1]: *** [Makefile:101: xmltest] Error 1
make[1]: Leaving directory '/build/bulletml/src/tinyxml'
make: *** [Makefile:33: tinyxml/tinyxml.o] Error 2
make: Leaving directory '/build/bulletml/src'
builder for '/nix/store/ah4ixhwqlrk79x7vm6zklrhh8617lj6s-bulletml-0.0.6.drv' failed with exit code 2
cannot build derivation '/nix/store/sikzxsqrpzcw41d21a3f0cv4p370l22d-rrootage-0.23a.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/ah4ixhwqlrk79x7vm6zklrhh8617lj6s-bulletml-0.0.6.drv', '/nix/store/sikzxsqrpzcw41d21a3f0cv4p370l22d-rrootage-0.23a.drv' failed
```
