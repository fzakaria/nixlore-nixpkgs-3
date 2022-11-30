From: "easymoney322" <easymoney322@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross-compiling OpenSSL 1.1 is broken on most platforms
Date: Wed, 30 Nov 2022 04:18:33 +0000
Message-ID: <82924.c1331625146@nixpkgs.nixlore.dev>
In-Reply-To: <82924@nixpkgs.nixlore.dev>
References: <82924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82924#issuecomment-1331625146
X-GitHub-Login: easymoney322
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry for necroposting, that's the second time I encounter this issue, and this page is still in top result.
The Issue is probably being caused by "--enable-static --disable-shared" flags. 
Try to "make distclean", then configure OpenSSL with "-static" instead of previous two flags, and run "make" after it. 


> I got the following error when building `openssl.dev` inside `buildInputs` attribute:
> 
> ```
> building
> build flags: -j1 -l1 SHELL=/nix/store/516z50fm1jbpcl32qnzy7kynrh0vl22w-bash-4.4-p23/bin/bash MANDIR=\$\(man\)/share/man MANSUFFIX=ssl
> /nix/store/03vh3lc5fymqjyck3v3rckbvs36qa74g-perl-5.32.0/bin/perl "-I." -Mconfigdata "util/dofile.pl" \
>     "-oMakefile" include/crypto/bn_conf.h.in > include/crypto/bn_conf.h
> /nix/store/03vh3lc5fymqjyck3v3rckbvs36qa74g-perl-5.32.0/bin/perl "-I." -Mconfigdata "util/dofile.pl" \
>     "-oMakefile" include/crypto/dso_conf.h.in > include/crypto/dso_conf.h
> /nix/store/03vh3lc5fymqjyck3v3rckbvs36qa74g-perl-5.32.0/bin/perl "-I." -Mconfigdata "util/dofile.pl" \
>     "-oMakefile" include/openssl/opensslconf.h.in > include/openssl/opensslconf.h
> make depend && make _all
> make[1]: Entering directory '/tmp/nix-build-openssl-1.1.1h-x86_64-unknown-linux-musl.drv-0/openssl-1.1.1h'
> make[1]: Leaving directory '/tmp/nix-build-openssl-1.1.1h-x86_64-unknown-linux-musl.drv-0/openssl-1.1.1h'
> make[1]: Entering directory '/tmp/nix-build-openssl-1.1.1h-x86_64-unknown-linux-musl.drv-0/openssl-1.1.1h'
> x86_64-unknown-linux-musl-gcc  -I. -Iinclude -fPIC -pthread -m64 -Wa,--noexecstack -Wall -O3 --disable-shared --enable-static --disable-shared -DOPENSSL_USE_NODELETE -DL_ENDIAN -DOPENSSL_PIC -DOPENSSL_CPUID_OBJ -DOPENSSL_IA32_SSE2 -DOPENSSL_BN_ASM_MONT -DOPENSSL_BN_ASM_MONT5 -DOPENSSL_BN_ASM_GF2m -DSHA1_ASM -DSHA256_ASM -DSHA512_ASM -DKECCAK1600_ASM -DRC4_ASM -DMD5_ASM -DAESNI_ASM -DVPAES_ASM -DGHASH_ASM -DECP_NISTZ256_ASM -DX25519_ASM -DPOLY1305_ASM -DOPENSSLDIR="\"/nix/store/ynqbb3qg52i53yn6camlclyda01dnhml-openssl-1.1.1h-x86_64-unknown-linux-musl/etc/ssl\"" -DENGINESDIR="\"/nix/store/ynqbb3qg52i53yn6camlclyda01dnhml-openssl-1.1.1h-x86_64-unknown-linux-musl/lib/engines-1.1\"" -DNDEBUG  -MMD -MF apps/app_rand.d.tmp -MT apps/app_rand.o -c -o apps/app_rand.o apps/app_rand.c
> cc1: error: unknown pass shared specified in '-fdisable'
> cc1: error: unknown pass static specified in '-fenable'
> cc1: error: unknown pass shared specified in '-fdisable'
> make[1]: *** [Makefile:708: apps/app_rand.o] Error 1
> make[1]: Leaving directory '/tmp/nix-build-openssl-1.1.1h-x86_64-unknown-linux-musl.drv-0/openssl-1.1.1h'
> make: *** [Makefile:174: all] Error 2
> ```
> 
> @ebkalderon does this error the same with you?
