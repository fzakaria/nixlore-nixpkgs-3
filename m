From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wireguard: 0.0.20190123 -> 0.0.20190406 [backport 19.03]
Date: Thu, 09 May 2019 11:45:13 +0000
Message-ID: <59762.c490869832@nixpkgs.nixlore.dev>
In-Reply-To: <59762@nixpkgs.nixlore.dev>
References: <59762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59762#issuecomment-490869832
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wireguard-0.0.20190123 seems to be broken with 5.1 kernel, too:
```
copying path '/nix/store/11sc1qdp5zw27k2836c2l8mvvd330a3f-linux-5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/07bp90bwm8gc8sxk0y54h42izk981xv3-source' from 'https://cache.nixos.org'...
copying path '/nix/store/hah16zwyf4glgijym2acrrxx378nac56-linux-5.1-dev' from 'https://cache.nixos.org'...
unpacking sources
unpacking source archive /nix/store/07bp90bwm8gc8sxk0y54h42izk981xv3-source
source root is source
patching sources
configuring
no configure script, doing nothing
building
  CC [M]  /build/source/src/main.o
In file included from <command-line>:0:0:
/build/source/src/compat/compat.h:783:10: fatal error: net/netfilter/nf_nat_core.h: No such file or directory
 #include <net/netfilter/nf_nat_core.h>
          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[4]: *** [/nix/store/hah16zwyf4glgijym2acrrxx378nac56-linux-5.1-dev/lib/modules/5.1.0/source/scripts/Makefile.build:276: /build/source/src/main.o] Error 1
make[3]: *** [/nix/store/hah16zwyf4glgijym2acrrxx378nac56-linux-5.1-dev/lib/modules/5.1.0/source/Makefile:1571: _module_/build/source/src] Error 2
make[2]: *** [Makefile:169: sub-make] Error 2
make[1]: *** [Makefile:15: __sub-make] Error 2
make: *** [Makefile:36: module] Error 2
builder for '/nix/store/xnz80bh68mij6ca8k9fkgrxa5z7s6rf0-wireguard-0.0.20190123.drv' failed with exit code 2
```
