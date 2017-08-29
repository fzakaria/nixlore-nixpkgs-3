From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mxu11x0: 1.3.11 -> 1.3.11+git2017-07-13
Date: Tue, 29 Aug 2017 07:25:17 +0000
Message-ID: <28662.c325578262@nixpkgs.nixlore.dev>
In-Reply-To: <28662@nixpkgs.nixlore.dev>
References: <28662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28662#issuecomment-325578262
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build for me:

```
/nix/store/48b4c1zjl5b8l2f70q9hav9kyr7gbwga-linux-3.18.0-dev/lib/modules/3.18.0/source/arch/x86/Makefile:114: stack-protector enabled but compiler support broken
In file included from /nix/store/48b4c1zjl5b8l2f70q9hav9kyr7gbwga-linux-3.18.0-dev/lib/modules/3.18.0/source/include/linux/compiler.h:54:0,
                 from /nix/store/48b4c1zjl5b8l2f70q9hav9kyr7gbwga-linux-3.18.0-dev/lib/modules/3.18.0/source/include/linux/linkage.h:4,
                 from /nix/store/48b4c1zjl5b8l2f70q9hav9kyr7gbwga-linux-3.18.0-dev/lib/modules/3.18.0/source/include/linux/kernel.h:6,
                 from /tmp/nix-build-mxu11x0-1.3.11+git2017-07-13-3.18.0.drv-0/mxu11x0-cbbb5ec2045939209117cb5fcd6c7c23bcc109ef-src/driver/mxu11x0.c:20:
/nix/store/48b4c1zjl5b8l2f70q9hav9kyr7gbwga-linux-3.18.0-dev/lib/modules/3.18.0/source/include/linux/compiler-gcc.h:107:30: fatal error: linux/compiler-gcc6.h: No such file or directory
 #include gcc_header(__GNUC__)
compilation terminated.
make[5]: *** [/nix/store/48b4c1zjl5b8l2f70q9hav9kyr7gbwga-linux-3.18.0-dev/lib/modules/3.18.0/source/scripts/Makefile.build:264: /tmp/nix-build-mxu11x0-1.3.11+git2017-07-13-3.18.0.drv-0/mxu11x0-cbbb5ec2045939209117cb5fcd6c7c23bcc109ef-src/driver/mxu11x0.o] Error 1
make[4]: *** [/nix/store/48b4c1zjl5b8l2f70q9hav9kyr7gbwga-linux-3.18.0-dev/lib/modules/3.18.0/source/Makefile:1398: _module_/tmp/nix-build-mxu11x0-1.3.11+git2017-07-13-3.18.0.drv-0/mxu11x0-cbbb5ec2045939209117cb5fcd6c7c23bcc109ef-src/driver] Error 2
make[3]: *** [Makefile:145: sub-make] Error 2
make[2]: *** [Makefile:24: __sub-make] Error 2
make[1]: *** [Makefile:35: module] Error 2
make: *** [Makefile:5: driver_make] Error 2
```

[build.txt](https://github.com/NixOS/nixpkgs/files/1259447/build.txt)

There is no gcc6 header in this file, so we might need newer linux headers.
