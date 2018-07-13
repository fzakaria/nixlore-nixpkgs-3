From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] couchdb2: 2.1.1 -> 2.1.2
Date: Fri, 13 Jul 2018 11:35:53 +0000
Message-ID: <43475.c404807937@nixpkgs.nixlore.dev>
In-Reply-To: <43475@nixpkgs.nixlore.dev>
References: <43475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43475#issuecomment-404807937
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43475&attempt_id=f9be7b7d-50dc-49be-8908-e34118b7f941)

Attempted: couchdb2

Partial log (click to expand)
```
./yarr/yarr/RegexJIT.h:73:10: note: candidate: void JSC::Yarr::RegexCodeBlock::set(int)
     void set(MacroAssembler::CodeRef ref) { m_ref = ref; }
          ^~~
./yarr/yarr/RegexJIT.h:73:10: note:   no known conversion for argument 1 from 'JSC::LinkBuffer::CodeRef {aka JSC::MacroAssemblerCodeRef}' to 'int'
make[1]: *** [config/rules.mk:1475: RegexJIT.o] Error 1
make[1]: Leaving directory '/build/js-1.8.5/js/src'
make: *** [config/rules.mk:754: default] Error 2
builder for '/nix/store/ymjrfaly9z2yp86g4zvp89p7iavb1i9g-spidermonkey-1.8.5.drv' failed with exit code 2
cannot build derivation '/nix/store/z16pyl7lk9qvy8x6sjdvfp2d57mzvkv6-couchdb-2.1.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/z16pyl7lk9qvy8x6sjdvfp2d57mzvkv6-couchdb-2.1.2.drv' failed
```
