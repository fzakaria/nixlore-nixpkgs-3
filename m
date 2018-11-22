From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wireguard kernel module fails to build
Date: Thu, 22 Nov 2018 13:01:16 +0000
Message-ID: <50916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50916
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Wireguard kernel module fails to build:
```
checking for execinfo.h... yes                                                                                                                                                                                                      
g++  -O2 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -DRAR_SMP -DUNRAR -c cmddata.cpp                                                                                                                                                
checking pthread.h usability... yes                                                                                                                                                                                                 
checking pthread.h presence... yes                                                                                                                                                                                                  
checking for pthread.h... yes                                                                                                                                                                                                       
checking for pthread_setname_np type... generic                                                                                                                                                                                     
checking signedness of mincore parameter... unsigned                                                                                                                                                                                
checking for proper overloaded template function disambiguation... yes                                                                                                                                                              
checking if instrumentation should be included... yes                                                                                                                                                                               
checking if compiler supports __attribute__((unused))... yes                                                                                                                                                                        
checking that generated files are newer than configure... done                                                                                                                                                                      
configure: creating ./config.status                                                                                                                                                                                                 
/bin/sh: perl: not foundBITS=64 -D_LARGEFILE_SOURCE -DRAR_SMP -DUNRAR -c ui.cpp                                                                                                                                                     
make[4]: *** [/build/source/src/crypto/Kbuild.include:43: /build/source/src/crypto/zinc/chacha20/chacha20-x86_64.S] Error 127                                                                                                       
make[4]: *** Deleting file '/build/source/src/crypto/zinc/chacha20/chacha20-x86_64.S'                                                                                                                                               
make[3]: *** [/nix/store/rnp271xyg0vq1if976gigl33hsmqhg2r-linux-4.14.82-dev/lib/modules/4.14.82/source/Makefile:1527: _module_/build/source/src] Error 2                                                                            
make[2]: *** [Makefile:146: sub-make] Error 2                                                                                                                                                                                       
make[1]: *** [Makefile:24: __sub-make] Error 2                                                                                                                                                                                      
make: *** [Makefile:36: module] Error 2                                                                                                                                                                                             
builder for '/nix/store/dgrm1dm1gqipiaj40klg4nkf7kb7njk0-wireguard-0.0.20181119.drv' failed with exit code 2                                                                                                                        
cannot build derivation '/nix/store/lbw3x743wj63v7mw6yabl6pp00wb88fm-kernel-modules.drv': 1 dependencies couldn't be built                                                                                                          
cannot build derivation '/nix/store/baa565s5iar3g5fvxl62fvvwb4n9znnl-nixos-system-servi-19.03.git.be43661.drv': 1 dependencies couldn't be built
```
### Steps to reproduce

Enable wireguard kernel module in the hardware-configuration.nix:

`boot.extraModulePackages = [ config.boot.kernelPackages.wireguard ];`

and rebuild on latest master.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.81, NixOS, 19.03.git.b7c87a1 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(hyper): `""`
 - channels(root): `"nixos-19.03pre158278.ea0b564c948"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50916
