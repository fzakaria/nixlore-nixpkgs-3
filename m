From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ats-pkg init at 3.2.1.8
Date: Mon, 13 Aug 2018 18:57:52 +0000
Message-ID: <44887.c412626678@nixpkgs.nixlore.dev>
In-Reply-To: <44887@nixpkgs.nixlore.dev>
References: <44887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44887#issuecomment-412626678
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Local build now gets fairly far with the following:

```
 nix-env --show-trace -f /home/brandon/workspace/nixpkgs -iA haskellPackages.ats-pkg  
```

The failure point appears to occur near the end of the build, though I don't know much about Haskell builds as yet:

```
[7 of 7] Compiling Language.ATS     ( src/Language/ATS.hs, dist/build/Language/ATS.p_o )
ignoring (possibly broken) abi-depends field for packages
Preprocessing test suite 'language-ats-test' for language-ats-1.5.0.0..
Building test suite 'language-ats-test' for language-ats-1.5.0.0..
[1 of 1] Compiling Main             ( test/Spec.hs, dist/build/language-ats-test/language-a
ts-test-tmp/Main.o )                                                                      
Linking dist/build/language-ats-test/language-ats-test ...
running tests
Running 1 test suites...
Test suite language-ats-test: RUNNING...
language-ats-test: test/data/stdlib/DATS: getPermissions:getFileStatus: does not exist (No 
such file or directory)                                                                   
Test suite language-ats-test: FAIL
Test suite logged to: dist/test/language-ats-1.5.0.0-language-ats-test.log
0 of 1 test suites (0 of 1 test cases) passed.
builder for '/nix/store/s7nqd67aiyww64w50zxxr2lxsa60vwdr-language-ats-1.5.0.0.drv' failed w
ith exit code 1                                                                           
cannot build derivation '/nix/store/dbwmqzgjh43pxnycfwiv8aknd8a3q664-shake-ats-1.9.0.2.drv'
: 1 dependencies couldn't be built                                                        
cannot build derivation '/nix/store/rw23zprmrng2df18akh2p7gfg3yazg5p-ats-pkg-3.1.0.12.drv':
 1 dependencies couldn't be built                                                         
error: build of '/nix/store/rw23zprmrng2df18akh2p7gfg3yazg5p-ats-pkg-3.1.0.12.drv' failed
```

Not sure what I've done to make @GrahamcOfBorg fail earlier. 

@vmchale , any ideas on the particular build error related to not finding the files?
@shlevy @puffnfresh Any suggestions in general for either the local build error or the @GrahamcOfBorg build error (or otherwise)?
