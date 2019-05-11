From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross-compiling haskell executables for Android
Date: Sat, 11 May 2019 09:38:40 +0000
Message-ID: <56493.c491496020@nixpkgs.nixlore.dev>
In-Reply-To: <56493@nixpkgs.nixlore.dev>
References: <56493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56493#issuecomment-491496020
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just checked the status of this again, with current `master` (i.e. 58213cd9ca6), and I get, now with GHC-8.6.5:

```
~/build/nixpkgs $ git log --oneline -n 1
58213cd9ca6 (HEAD -> master, origin/master, origin/HEAD) Merge #60740: ffmpeg*: 4.1.2 -> 4.1.3
~/build/nixpkgs $ nix-build -A pkgsCross.aarch64-android-prebuilt.haskellPackages.hello
…
inplace/bin/deriveConstants --gen-haskell-type -o includes/dist-derivedconstants/header/GHCConstantsHaskellType.hs --tmpdir includes/dist-derivedconstants/header/ --gcc-program "/nix/store/9bkrc4s13jjbig895gl7fbyq4a5lfyr2-aarch64-unknown-linux-android-ndk-gcc-binutils-wrapper/bin/aarch64-unknown-linux-android-cc" --gcc-flag -Wall --gcc-flag -Wno-unknown-pragmas --gcc-flag -fno-stack-protector --gcc-flag -Iincludes --gcc-flag -Iincludes/dist --gcc-flag -Iincludes/dist-derivedconstants/header --gcc-flag -Iincludes/dist-ghcconstants/header --gcc-flag -Irts --gcc-flag -fcommon --nm-program "/nix/store/jbx7bdyzmfbrcdm50g68vq8ljw3yd7nr-ndk-gcc-binutils/bin/aarch64-unknown-linux-android-nm" --objdump-program "aarch64-unknown-linux-android-objdump" --target-os "linux_android"
inplace/bin/deriveConstants --gen-haskell-wrappers -o includes/dist-derivedconstants/header/GHCConstantsHaskellWrappers.hs --tmpdir includes/dist-derivedconstants/header/ --gcc-program "/nix/store/9bkrc4s13jjbig895gl7fbyq4a5lfyr2-aarch64-unknown-linux-android-ndk-gcc-binutils-wrapper/bin/aarch64-unknown-linux-android-cc" --gcc-flag -Wall --gcc-flag -Wno-unknown-pragmas --gcc-flag -fno-stack-protector --gcc-flag -Iincludes --gcc-flag -Iincludes/dist --gcc-flag -Iincludes/dist-derivedconstants/header --gcc-flag -Iincludes/dist-ghcconstants/header --gcc-flag -Irts --gcc-flag -fcommon --nm-program "/nix/store/jbx7bdyzmfbrcdm50g68vq8ljw3yd7nr-ndk-gcc-binutils/bin/aarch64-unknown-linux-android-nm" --objdump-program "aarch64-unknown-linux-android-objdump" --target-os "linux_android"
inplace/bin/deriveConstants --gen-haskell-exports -o includes/dist-derivedconstants/header/GHCConstantsHaskellExports.hs --tmpdir includes/dist-derivedconstants/header/ --gcc-program "/nix/store/9bkrc4s13jjbig895gl7fbyq4a5lfyr2-aarch64-unknown-linux-android-ndk-gcc-binutils-wrapper/bin/aarch64-unknown-linux-android-cc" --gcc-flag -Wall --gcc-flag -Wno-unknown-pragmas --gcc-flag -fno-stack-protector --gcc-flag -Iincludes --gcc-flag -Iincludes/dist --gcc-flag -Iincludes/dist-derivedconstants/header --gcc-flag -Iincludes/dist-ghcconstants/header --gcc-flag -Irts --gcc-flag -fcommon --nm-program "/nix/store/jbx7bdyzmfbrcdm50g68vq8ljw3yd7nr-ndk-gcc-binutils/bin/aarch64-unknown-linux-android-nm" --objdump-program "aarch64-unknown-linux-android-objdump" --target-os "linux_android"
inplace/bin/deriveConstants --gen-header -o includes/dist-derivedconstants/header/DerivedConstants.h --tmpdir includes/dist-derivedconstants/header/ --gcc-program "/nix/store/9bkrc4s13jjbig895gl7fbyq4a5lfyr2-aarch64-unknown-linux-android-ndk-gcc-binutils-wrapper/bin/aarch64-unknown-linux-android-cc" --gcc-flag -Wall --gcc-flag -Wno-unknown-pragmas --gcc-flag -fno-stack-protector --gcc-flag -Iincludes --gcc-flag -Iincludes/dist --gcc-flag -Iincludes/dist-derivedconstants/header --gcc-flag -Iincludes/dist-ghcconstants/header --gcc-flag -Irts --gcc-flag -fcommon --nm-program "/nix/store/jbx7bdyzmfbrcdm50g68vq8ljw3yd7nr-ndk-gcc-binutils/bin/aarch64-unknown-linux-android-nm" --objdump-program "aarch64-unknown-linux-android-objdump" --target-os "linux_android"
In file included from includes/dist-derivedconstants/header/tmp.c:13:
In file included from includes/Rts.h:168:
includes/rts/OSThreads.h:157:4: error: "Threads not supported"
#  error "Threads not supported"
   ^
includes/rts/OSThreads.h:165:8: error: unknown type name 'OSThreadId'
extern OSThreadId osThreadId      ( void );
       ^
includes/rts/OSThreads.h:169:31: error: expected ';' after top level declarator
typedef void* OSThreadProcAttr OSThreadProc(void *);
                              ^
                              ;
includes/rts/OSThreads.h:171:37: error: unknown type name 'OSThreadId'
extern int  createOSThread        ( OSThreadId* tid, char *name,
                                    ^
includes/rts/OSThreads.h:172:37: error: unknown type name 'OSThreadProc'; did you mean 'OSThreadProcAttr'?
                                    OSThreadProc *startProc, void *param);
                                    ^~~~~~~~~~~~
                                    OSThreadProcAttr
includes/rts/OSThreads.h:169:15: note: 'OSThreadProcAttr' declared here
typedef void* OSThreadProcAttr OSThreadProc(void *);
              ^
includes/rts/OSThreads.h:173:37: error: unknown type name 'OSThreadId'
extern bool osThreadIsAlive       ( OSThreadId id );
                                    ^
includes/rts/OSThreads.h:174:36: error: unknown type name 'OSThreadId'
extern void interruptOSThread     (OSThreadId id);
                                   ^
includes/rts/OSThreads.h:179:37: error: unknown type name 'Condition'
extern void initCondition         ( Condition* pCond );
                                    ^
includes/rts/OSThreads.h:180:37: error: unknown type name 'Condition'
extern void closeCondition        ( Condition* pCond );
                                    ^
includes/rts/OSThreads.h:181:37: error: unknown type name 'Condition'
extern bool broadcastCondition    ( Condition* pCond );
                                    ^
includes/rts/OSThreads.h:182:37: error: unknown type name 'Condition'
extern bool signalCondition       ( Condition* pCond );
                                    ^
includes/rts/OSThreads.h:183:37: error: unknown type name 'Condition'
extern bool waitCondition         ( Condition* pCond, Mutex* pMut );
                                    ^
includes/rts/OSThreads.h:183:55: error: unknown type name 'Mutex'
extern bool waitCondition         ( Condition* pCond, Mutex* pMut );
                                                      ^
includes/rts/OSThreads.h:188:37: error: unknown type name 'Mutex'
extern void initMutex             ( Mutex* pMut );
                                    ^
includes/rts/OSThreads.h:189:37: error: unknown type name 'Mutex'
extern void closeMutex            ( Mutex* pMut );
                                    ^
includes/rts/OSThreads.h:194:26: error: unknown type name 'ThreadLocalKey'
void  newThreadLocalKey (ThreadLocalKey *key);
                         ^
includes/rts/OSThreads.h:195:26: error: unknown type name 'ThreadLocalKey'
void *getThreadLocalVar (ThreadLocalKey *key);
                         ^
includes/rts/OSThreads.h:196:26: error: unknown type name 'ThreadLocalKey'
void  setThreadLocalVar (ThreadLocalKey *key, void *value);
                         ^
includes/rts/OSThreads.h:197:27: error: unknown type name 'ThreadLocalKey'
void  freeThreadLocalKey (ThreadLocalKey *key);
                          ^
fatal error: too many errors emitted, stopping now [-ferror-limit=]
20 errors generated.
Executing "/nix/store/9bkrc4s13jjbig895gl7fbyq4a5lfyr2-aarch64-unknown-linux-android-ndk-gcc-binutils-wrapper/bin/aarch64-unknown-linux-android-cc" failed
libraries/hpc/ghc.mk:3: libraries/hpc/dist-boot/build/.depend-v.haskell: No such file or directory
make[1]: *** [includes/ghc.mk:193: includes/dist-derivedconstants/header/DerivedConstants.h] Error 1
make[1]: *** Waiting for unfinished jobs....
make: *** [Makefile:125: all] Error 2
builder for '/nix/store/6blaw2jybinmdz14x1gx4cmvdim30m2g-aarch64-unknown-linux-android-ghc-8.6.5.drv' failed with exit code 2
```

So things are changing…
