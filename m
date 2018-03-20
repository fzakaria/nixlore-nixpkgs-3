From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell package pure-zlib is missing test dependencies.
Date: Tue, 20 Mar 2018 23:50:19 +0000
Message-ID: <37499.c374795959@nixpkgs.nixlore.dev>
In-Reply-To: <37499@nixpkgs.nixlore.dev>
References: <37499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37499#issuecomment-374795959
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I jailbroke it and the the tests fail anyway.

```
Building executable 'deflate' for pure-zlib-0.6..
[1 of 1] Compiling Main             ( Deflate.hs, dist/build/deflate/deflate-tmp/Main.dyn_o )
Linking dist/build/deflate/deflate ...
running tests
Running 1 test suites...
Test suite test-zlib: RUNNING...
test-zlib: test/test-cases/randtest1.z: openBinaryFile: does not exist (No such file or directory)
Test suite test-zlib: FAIL
Test suite logged to: dist/test/pure-zlib-0.6-test-zlib.log
0 of 1 test suites (0 of 1 test cases) passed.
```

So it should be set to `dontCheck`. `nix-shell -p "haskell.lib.dontCheck (haskellPackages.pure-zlib)"` succeeds.
