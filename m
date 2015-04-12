From: "j-keck" <j-keck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: building ghcjs under linux/32bit fails
Date: Sun, 12 Apr 2015 16:45:29 +0000
Message-ID: <7341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7341
X-GitHub-Login: j-keck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

because the directory `/nix/store/k0xw9ip.../share/ghcjs/i386-linux-0.1.0-7.8.4/ghcjs/ghcjs-boot` is missing.

note the **i386-linux-0.1.0-7.8.4** in the path.

`ghcjs/default.nix` should create that path in the `preBuild` phase. it use the `libDir` variable which is defined as `libDir = "share/ghcjs/${pkgs.stdenv.system}-${version}-${ghc.version}/ghcjs";`

`${pkgs.stdenv.system}` is defined as "i686-linux":
```
[root@nixos32:~]# nix-repl '<nixpkgs>'
Welcome to Nix version 1.8. Type :? for help.

Loading ‘<nixpkgs>’...
Added 4983 variables.

nix-repl> pkgs.stdenv.system
"i686-linux"
```
so it creates the path, but under `/nix/store/k0xw9ip.../share/ghcjs/i686-linux-0.1.0-7.8.4/ghcjs/ghcjs-boot`:
```
[root@nixos32:/nix/store/k0xw9ip2qha420y8j8fyqs12md17bp6g-haskell-ghcjs-ghc7.8.4-0.1.0-shared/share/ghcjs]# ls */ghcjs
i386-linux-0.1.0-7.8.4/ghcjs:
ghcjs_boot.charlie

i686-linux-0.1.0-7.8.4/ghcjs:
ghcjs-boot  shims
```
---
### system
```
[root@nixos32:~]# nixos-version 
15.05pre60707.4e51a46 (Dingo)
[root@nixos32:~]# cat /nix/var/nix/profiles/per-user/root/channels/nixpkgs/.version-suffix 
pre59184.e07ea5c
```
### command / log tail
```
[root@nixos32:~]# nix-env -iA nixpkgs.ghc.ghcjs
...

===========================================================================

   Boot libraries installation for GHCJS

===========================================================================

   ghcjs-boot will install the libraries and runtime system for GHCJS


  boot program
  ------------

   ghcjs-boot program version   0.1.0                                                                                                                                   
                file location   /nix/store/k0xw9ip2qha420y8j8fyqs12md17bp6g-haskell-ghcjs-ghc7.8.4-0.1.0-shared/bin/ghcjs-boot-0.1.0-7.8.4                              
                last modified   2015-04-12 16:21:05 UTC                                                                                                                 

     using configuration file   /nix/store/k0xw9ip2qha420y8j8fyqs12md17bp6g-haskell-ghcjs-ghc7.8.4-0.1.0-shared/share/i386-linux-ghc-7.8.4/ghcjs-0.1.0/lib/etc/boot.yaml
            current directory   /tmp/nix-build-haskell-ghcjs-ghc7.8.4-0.1.0-shared.drv-0/ghcjs-4b9461e                                                                  

  boot configuration
  ------------------

     installation directory   /nix/store/k0xw9ip2qha420y8j8fyqs12md17bp6g-haskell-ghcjs-ghc7.8.4-0.1.0-shared/share/ghcjs/i386-linux-0.1.0-7.8.4/ghcjs               
          global package DB   /nix/store/k0xw9ip2qha420y8j8fyqs12md17bp6g-haskell-ghcjs-ghc7.8.4-0.1.0-shared/share/ghcjs/i386-linux-0.1.0-7.8.4/ghcjs/package.conf.d
   user package DB location   /homeless-shelter/.ghcjs/i386-linux-0.1.0-7.8.4                                                                                        

              GHCJS version   0.1.0                                                                                                                                  
           program location   /nix/store/k0xw9ip2qha420y8j8fyqs12md17bp6g-haskell-ghcjs-ghc7.8.4-0.1.0-shared/bin/ghcjs                                              
               library path   /nix/store/k0xw9ip2qha420y8j8fyqs12md17bp6g-haskell-ghcjs-ghc7.8.4-0.1.0-shared/share/ghcjs/i386-linux-0.1.0-7.8.4/ghcjs               
              last modified   2015-04-12 16:21:05 UTC                                                                                                                

                GHC version   7.8.4                                                                                                                                  
                   location   /nix/store/k3vd5c672pp2rs1fs08gwi17vlaskk2z-ghc-7.8.4-wrapper/bin/ghc                                                                  
               library path   /nix/store/sgqylbk1iy1a1h0pzsa2wjm0xc4pprjp-ghc-7.8.4/lib/ghc-7.8.4                                                                    

      cabal-install version   1.22.0.0                                                                                                                               
                   location   /nix/store/wwc5l3v220aqsda3ff1gbsfrdz0s6ca9-cabal-install-1.22.0.0/bin/cabal                                                           

          ghcjs-pkg version   0.1.0                                                                                                                                  
                   location   /nix/store/k0xw9ip2qha420y8j8fyqs12md17bp6g-haskell-ghcjs-ghc7.8.4-0.1.0-shared/bin/ghcjs-pkg                                          

                 quick boot   No                                                                                                                                     
           clean tree first   No                                                                                                                                     
           development boot   Yes                                                                                                                                    
                 native too   No                                                                                                                                     

  packages
  --------

   stage 1a

   - ./boot/array
   - ./boot/base
   - ./boot/binary
   - ./boot/bytestring
   - ./boot/containers
   - ./boot/deepseq
   - ./boot/integer-gmp
   - ./boot/pretty
   - ./boot/primitive
   - ./boot/template-haskell

   ghcjs-prim:  ./ghcjs/ghcjs-prim

   stage 1b

   - ./boot/directory
   - ./boot/filepath
   - ./boot/old-locale
   - ./boot/process
   - ./boot/time
   - ./boot/unix

   Cabal:  ./boot/cabal/Cabal

   stage 2

   - ./boot/async
   - ./boot/aeson
   - ./boot/attoparsec
   - ./boot/case-insensitive
   - ./boot/dlist
   - ./boot/extensible-exceptions
   - ./boot/hashable
   - ./boot/mtl
   - ./boot/old-time
   - ./boot/parallel
   - ./boot/scientific
   - ./boot/stm
   - ./boot/syb
   - ./boot/text
   - ./boot/transformers
   - ./boot/unordered-containers
   - ./boot/vector
   - ./ghcjs/ghcjs-base




===========================================================================

   Configured programs

===========================================================================

   program         version    location                                                                                         

   ghcjs           0.1.0      /nix/store/k0xw9ip2qha420y8j8fyqs12md17bp6g-haskell-ghcjs-ghc7.8.4-0.1.0-shared/bin/ghcjs        
   ghcjs-pkg       0.1.0      /nix/store/k0xw9ip2qha420y8j8fyqs12md17bp6g-haskell-ghcjs-ghc7.8.4-0.1.0-shared/bin/ghcjs-pkg    
   ghcjs-run       -          /nix/store/k0xw9ip2qha420y8j8fyqs12md17bp6g-haskell-ghcjs-ghc7.8.4-0.1.0-shared/bin/ghcjs-run    
   ghc             7.8.4      /nix/store/k3vd5c672pp2rs1fs08gwi17vlaskk2z-ghc-7.8.4-wrapper/bin/ghc                            
   ghc-pkg         -          /nix/store/k3vd5c672pp2rs1fs08gwi17vlaskk2z-ghc-7.8.4-wrapper/bin/ghc-pkg                        
   cabal           1.22.0.0   /nix/store/wwc5l3v220aqsda3ff1gbsfrdz0s6ca9-cabal-install-1.22.0.0/bin/cabal                     
   node            v0.12.0    /nix/store/034hm3a2r44n92f7n044k8220zw94xzr-nodejs-0.12.0/bin/node                               
   haddock-ghcjs   -          /nix/store/k0xw9ip2qha420y8j8fyqs12md17bp6g-haskell-ghcjs-ghc7.8.4-0.1.0-shared/bin/haddock-ghcjs
   git             -          /nix/store/9j3i0wpq04vkcsa6p8pczdhqmj3gfz85-git-2.3.2/bin/git                                    
   alex            -          /nix/store/amp33yxh81mmprpmlji5b09pi8r6b2ch-alex-3.1.3/bin/alex                                  
   happy           -          /nix/store/rkgj4ic17psgazmsi69il9slmn6sakld-happy-1.19.4/bin/happy                               
   tar             -          /nix/store/2sya9sf4z52z6jg7vkqlccz0z8mj2q0a-gnutar-1.27.1/bin/tar                                
   cpp             -          /nix/store/grixz3mkdx3pzrdqpnrkmf3y3aw5jip0-gcc-wrapper-4.8.4/bin/cpp                            
   bash            -          /nix/store/6wr6gqkmi9fgbfgycsj7y3q9056akvxc-bash-4.3-p33/bin/bash                                
   autoreconf      -          /nix/store/4jjflpsfk972p0by8d6hbbimr7zhmz91-autoconf-2.69/bin/autoreconf                         
   make            -          /nix/store/xayzbwhzpp45w83427a6v8yln34aipsf-gnumake-3.82/bin/make                                




===========================================================================

   Installation sources

===========================================================================

       shims (runtime system)                                                                                                                                             
                                /nix/store/k0xw9ip2qha420y8j8fyqs12md17bp6g-haskell-ghcjs-ghc7.8.4-0.1.0-shared/share/i386-linux-ghc-7.8.4/ghcjs-0.1.0/lib/shims          
                                /nix/store/k0xw9ip2qha420y8j8fyqs12md17bp6g-haskell-ghcjs-ghc7.8.4-0.1.0-shared/share/i386-linux-ghc-7.8.4/ghcjs-0.1.0/lib/cache/shims.tar

               boot libraries                                                                                                                                             
                                /nix/store/k0xw9ip2qha420y8j8fyqs12md17bp6g-haskell-ghcjs-ghc7.8.4-0.1.0-shared/share/i386-linux-ghc-7.8.4/ghcjs-0.1.0/lib/ghcjs-boot     
                                /nix/store/k0xw9ip2qha420y8j8fyqs12md17bp6g-haskell-ghcjs-ghc7.8.4-0.1.0-shared/share/i386-linux-ghc-7.8.4/ghcjs-0.1.0/lib/cache/boot.tar 

                   test suite                                                                                                                                             
                                /nix/store/k0xw9ip2qha420y8j8fyqs12md17bp6g-haskell-ghcjs-ghc7.8.4-0.1.0-shared/share/i386-linux-ghc-7.8.4/ghcjs-0.1.0/test               
                                /nix/store/k0xw9ip2qha420y8j8fyqs12md17bp6g-haskell-ghcjs-ghc7.8.4-0.1.0-shared/share/i386-linux-ghc-7.8.4/ghcjs-0.1.0/lib/cache/test.tar 

          configuration files                                                                                                                                             
                                /nix/store/k0xw9ip2qha420y8j8fyqs12md17bp6g-haskell-ghcjs-ghc7.8.4-0.1.0-shared/share/i386-linux-ghc-7.8.4/ghcjs-0.1.0/lib/etc            

                documentation                                                                                                                                             
                                /nix/store/k0xw9ip2qha420y8j8fyqs12md17bp6g-haskell-ghcjs-ghc7.8.4-0.1.0-shared/share/i386-linux-ghc-7.8.4/ghcjs-0.1.0/doc                

   bootstrap GHC library path                                                                                                                                             
                                /nix/store/sgqylbk1iy1a1h0pzsa2wjm0xc4pprjp-ghc-7.8.4/lib/ghc-7.8.4                                                                       

  development source repositories
  -------------------------------

   shims (master)

   - https://github.com/ghcjs/shims

   ghcjs-boot (master)

   - https://github.com/ghcjs/ghcjs-boot


/tmp/nix-build-haskell-ghcjs-ghc7.8.4-0.1.0-shared.drv-0/ghcjs-4b9461e$ rm_f /nix/store/k0xw9ip2qha420y8j8fyqs12md17bp6g-haskell-ghcjs-ghc7.8.4-0.1.0-shared/share/ghcjs/i386-linux-0.1.0-7.8.4/ghcjs/ghcjs_boot.completed
no checkpoint ghcjs-boot checkpoints file because of /nix/store/k0xw9ip2qha420y8j8fyqs12md17bp6g-haskell-ghcjs-ghc7.8.4-0.1.0-shared/share/ghcjs/i386-linux-0.1.0-7.8.4/ghcjs/ghcjs_boot.charlie: openBinaryFile: does not exist (No such file or directory)
/tmp/nix-build-haskell-ghcjs-ghc7.8.4-0.1.0-shared.drv-0/ghcjs-4b9461e$ mkdir_p /nix/store/k0xw9ip2qha420y8j8fyqs12md17bp6g-haskell-ghcjs-ghc7.8.4-0.1.0-shared/share/ghcjs/i386-linux-0.1.0-7.8.4/ghcjs
/tmp/nix-build-haskell-ghcjs-ghc7.8.4-0.1.0-shared.drv-0/ghcjs-4b9461e$ appending /nix/store/k0xw9ip2qha420y8j8fyqs12md17bp6g-haskell-ghcjs-ghc7.8.4-0.1.0-shared/share/ghcjs/i386-linux-0.1.0-7.8.4/ghcjs/ghcjs_boot.charlie
/tmp/nix-build-haskell-ghcjs-ghc7.8.4-0.1.0-shared.drv-0/ghcjs-4b9461e$ mkdir_p /nix/store/k0xw9ip2qha420y8j8fyqs12md17bp6g-haskell-ghcjs-ghc7.8.4-0.1.0-shared/share/ghcjs/i386-linux-0.1.0-7.8.4/ghcjs
/tmp/nix-build-haskell-ghcjs-ghc7.8.4-0.1.0-shared.drv-0/ghcjs-4b9461e$ appending /nix/store/k0xw9ip2qha420y8j8fyqs12md17bp6g-haskell-ghcjs-ghc7.8.4-0.1.0-shared/share/ghcjs/i386-linux-0.1.0-7.8.4/ghcjs/ghcjs_boot.charlie
/nix/store/k0xw9ip2qha420y8j8fyqs12md17bp6g-haskell-ghcjs-ghc7.8.4-0.1.0-shared/share/ghcjs/i386-linux-0.1.0-7.8.4/ghcjs$ preparing development boot tree
/nix/store/k0xw9ip2qha420y8j8fyqs12md17bp6g-haskell-ghcjs-ghc7.8.4-0.1.0-shared/share/ghcjs/i386-linux-0.1.0-7.8.4/ghcjs$ cloning ghcjs-boot git repository
not a directory: /nix/store/k0xw9ip2qha420y8j8fyqs12md17bp6g-haskell-ghcjs-ghc7.8.4-0.1.0-shared/share/ghcjs/i386-linux-0.1.0-7.8.4/ghcjs/ghcjs-boot
builder for ‘/nix/store/h0h6rwhwpd4yijvlnlx7hdjfsxbkmbkc-haskell-ghcjs-ghc7.8.4-0.1.0-shared.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/j53hxs34s4p19gj9v9scla05ndg06s14-ghcjs-ghc7.8.4-0.1.0-wrapper.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/j53hxs34s4p19gj9v9scla05ndg06s14-ghcjs-ghc7.8.4-0.1.0-wrapper.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7341
