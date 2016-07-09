From: "rprechelt" <rprechelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gcc fails to build on OS X
Date: Sat, 09 Jul 2016 08:07:30 +0000
Message-ID: <16806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16806
X-GitHub-Login: rprechelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

With a completely fresh install of OS X 10.11,  `nixpkgs.gcc6`, `nixpkgs.gcc46`, `nixpkgs.gcc48`, `nixpkgs.gcc49` and `nixpkgs.gcc` fail to build. In fact, I've been unable to get any gcc package to build successfully. I tried before and after installing XCode and the command line tools, and regenerating the locate database with no changes in the results. 

Attempting `nix-env -iA nixpkgs.gcc6` results in the following error:

```
ld: library not found for -lc
collect2: error: ld returned 1 exit status
Makefile:945: recipe for target 'libgcc_s.dylib' failed
make[3]: *** [libgcc_s.dylib] Error 1
make[3]: *** Waiting for unfinished jobs....
make[3]: Leaving directory '/private/var/folders/mt/c_dppb2s51bbvm3yy67mns080000gn/T/nix-build-gcc-6.1.0.drv-0/build/x86_64-apple-darwin15.5.0/libgcc'
```

and

```
make[3]: Leaving directory '/private/var/folders/mt/c_dppb2s51bbvm3yy67mns080000gn/T/nix-build-gcc-6.1.0.drv-0/build/x86_64-apple-darwin15.5.0/libgcc'
Makefile:14906: recipe for target 'all-stage1-target-libgcc' failed
make[2]: *** [all-stage1-target-libgcc] Error 2
make[2]: Leaving directory '/private/var/folders/mt/c_dppb2s51bbvm3yy67mns080000gn/T/nix-build-gcc-6.1.0.drv-0/build'
Makefile:19116: recipe for target 'stage1-bubble' failed
make[1]: *** [stage1-bubble] Error 2
make[1]: Leaving directory '/private/var/folders/mt/c_dppb2s51bbvm3yy67mns080000gn/T/nix-build-gcc-6.1.0.drv-0/build'
Makefile:19420: recipe for target 'bootstrap' failed
make: *** [bootstrap] Error 2
```

yet `locate libc.dylib` returns 

```
/nix/store/d6pmsgblamr0wfvpdzikv8xnlfs5sjym-Libsystem-osx-10.9.5/lib/libc.dylib
/nix/store/w090w1675pg26kcwj7ka9f42c0a87wg9-Libsystem-osx-10.9.5/lib/libc.dylib
/usr/lib/libc.dylib
```
### Steps to reproduce

`nix-env -i nixpkgs.gcc6` on OS X 10.11. 
## Technical details
- System: OS X 10.11 - completely fresh install (wiped, and then reinstalled)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.09pre83147.df89584

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16806
