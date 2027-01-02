From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsLLVM.sqlite
Date: Sat, 02 Jan 2027 13:16:52 +0000
Message-ID: <495182.c8307713597@nixpkgs.nixlore.dev>
In-Reply-To: <495182@nixpkgs.nixlore.dev>
References: <495182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495182#issuecomment-8307713597
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's still failing on 32495c760d5d963a175b0048d9447612acc3574f that included in branch `nixos-26.11`:
```sh
$ nix build github:NixOS/nixpkgs/32495c760d5d963a175b0048d9447612acc3574f#pkgsLLVM.sqlite
[...]
FAILED: All-O0 ext/session/session1.test (3)                                   
FAILED: All-O0 ext/session/sessionat.test (1)                                  
FAILED: All-O0 test/sharedA.test (3)                                           
FAILED: All-O0 test/thread3.test (1)                                           
FAILED: All-O0 ext/session/sessionrowid.test (1)                               
FAILED: All-O0 test/notify2.test (3)                                           
FAILED: All-O0 test/walsetlk_recover.test (3)                                  
FAILED: All-O0 test/walsetlk.test (3)                                          
FAILED: All-Debug ext/session/session1.test (1)                                
FAILED: All-Debug ext/session/sessionat.test (1)                               
FAILED: All-Debug test/sharedA.test (3)                                        
FAILED: All-Debug test/thread3.test (3)                                        
FAILED: All-Debug test/walsetlk.test (2)                                       
FAILED: All-Debug test/walsetlk_recover.test (2)                               
FAILED: All-Debug ext/session/sessionrowid.test (1)                            
FAILED: All-Debug test/notify2.test (1)                                        
08:10 bld(10/10) fuzz(54/54) tcl(2580/2580) f16 ETC 00:00                      
16 failures:
FAILED: All-O0 ext/session/session1.test
FAILED: All-O0 ext/session/sessionat.test
FAILED: All-O0 test/sharedA.test
FAILED: All-O0 test/thread3.test
FAILED: All-O0 ext/session/sessionrowid.test
FAILED: All-O0 test/notify2.test
FAILED: All-Debug ext/session/session1.test
FAILED: All-Debug ext/session/sessionat.test
FAILED: All-Debug test/sharedA.test
FAILED: All-Debug test/thread3.test
FAILED: All-Debug ext/session/sessionrowid.test
FAILED: All-Debug test/notify2.test
FAILED: All-O0 test/walsetlk_recover.test
FAILED: All-O0 test/walsetlk.test
FAILED: All-Debug test/walsetlk_recover.test
FAILED: All-Debug test/walsetlk.test
Test database is /build/sqlite-src-3540100/testrunner.db
Test log is /build/sqlite-src-3540100/testrunner.log
16 errors out of 991781 tests in 08:10 on  Linux 64-bit
SQLite 2026-10-16 14:45:20 555e07ef33f69a0957d24d8e555b702464a131d6f1607f4c3c1e
make: *** [/build/sqlite-src-3540100/main.mk:1903: devtest] Error 1
```
IDK does these failed tests related to libgcc, executable stack and unwind.
