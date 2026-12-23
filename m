From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tcl,tk: 8.6.16 -> 8.6.19
Date: Wed, 23 Dec 2026 09:53:55 +0000
Message-ID: <606334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606334
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223095355.i0k1sb5LPYOExSQIAb5-94MO2tNC16Qu17LVxho2SqE@z>

Breaks sqlite unfortunately. I have yet to investigate why.
```
Running phase: checkPhase                                                                                 
check flags: SHELL=/nix/store/9xbbpzw6zq2ymsb3lyj17wg5c0651bpc-bash-5.3p20/bin/bash VERBOSE=y test        
/nix/store/z1lpfha8898i99n6l232jd0mz8pn7z9h-tcl-8.6.19/bin/tclsh /build/sqlite-src-3540100/tool/srctree-ch
eck.tcl                                                                                                   
gcc -g -o srcck1 /build/sqlite-src-3540100/tool/srcck1.c                                                  
./srcck1 sqlite3.c                                                                                        
/nix/store/z1lpfha8898i99n6l232jd0mz8pn7z9h-tcl-8.6.19/bin/tclsh /build/sqlite-src-3540100/test/testrunner
.tcl mdevtest                                                                                             
splitting work across 19 cores                                                                            
built testset in 190ms..     
FAILED: All-O0 test/e_select.test (1)                                                                     
FAILED: All-O0 test/nan.test (9)                                                                          
FAILED: All-Debug test/e_select.test (15)                                                                 
FAILED: All-Debug test/nan.test (13)                                                                      
                                                                                                          
4 failures:                                                                                               
FAILED: All-O0 test/e_select.test                                                                         
FAILED: All-O0 test/nan.test                                                                              
FAILED: All-Debug test/e_select.test                                                                      
FAILED: All-Debug test/nan.test                                                                           
Test database is /build/sqlite-src-3540100/testrunner.db                                                  
Test log is /build/sqlite-src-3540100/testrunner.log                                                      
4 errors out of 990485 tests in 03:21 on  Linux 64-bit                                                    
SQLite 2026-10-16 14:45:20 555e07ef33f69a0957d24d8e555b702464a131d6f1607f4c3c1e                           
make: *** [/build/sqlite-src-3540100/main.mk:1903: devtest] Error 1  
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/606334
base-commit: aab949efc042c38542b53e07f5d89c6bd66189bc
