From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] couchdb2: 2.1.2 -> 2.2.0
Date: Fri, 17 Aug 2018 11:51:13 +0000
Message-ID: <45246.c413841370@nixpkgs.nixlore.dev>
In-Reply-To: <45246@nixpkgs.nixlore.dev>
References: <45246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45246#issuecomment-413841370
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45246&attempt_id=32bf103c-7b23-44f2-b071-da9cf5022bad)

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
builder for '/nix/store/spbsmvx3zxnhk6l145dcw3ci139xylbz-spidermonkey-1.8.5.drv' failed with exit code 2
cannot build derivation '/nix/store/17saw3gk277kwq6lyd4xbzmam00g8irw-couchdb-2.2.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/17saw3gk277kwq6lyd4xbzmam00g8irw-couchdb-2.2.0.drv' failed
```
