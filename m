From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virtualbox guest fails with latest kernel. Missing ttm library.
Date: Wed, 25 Sep 2019 08:55:01 +0000
Message-ID: <65689.c534922960@nixpkgs.nixlore.dev>
In-Reply-To: <65689@nixpkgs.nixlore.dev>
References: <65689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65689#issuecomment-534922960
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I take that back - it's now failing at a later stage:

```
/build/install/src/vboxguest-6.0.10/vboxguest/r0drv/linux/mp-r0drv-linux.c: In function 'VBoxGuest_RTMpOnAll':
/build/install/src/vboxguest-6.0.10/vboxguest/r0drv/linux/mp-r0drv-linux.c:287:18: error: void value not ignored as it ought to be
         int rc = smp_call_function(rtmpLinuxAllWrapper, &Args, 0 /* wait */);
                  ^~~~~~~~~~~~~~~~~
/build/install/src/vboxguest-6.0.10/vboxguest/r0drv/linux/mp-r0drv-linux.c: In function 'VBoxGuest_RTMpOnOthers':
/build/install/src/vboxguest-6.0.10/vboxguest/r0drv/linux/mp-r0drv-linux.c:341:8: error: void value not ignored as it ought to be
     rc = smp_call_function(rtmpLinuxWrapper, &Args, 1 /* wait */);
        ^
  CC [M]  /build/install/src/vboxguest-6.0.10/vboxguest/generic/RTSemEventMultiWaitNoResume-2-ex-generic.o
  CC [M]  /build/install/src/vboxguest-6.0.10/vboxguest/generic/rtStrFormatKernelAddress-generic.o
  CC [M]  /build/install/src/vboxguest-6.0.10/vboxguest/generic/errvars-generic.o
/build/install/src/vboxguest-6.0.10/vboxguest/r0drv/linux/memuserkernel-r0drv-linux.o: warning: objtool: rtR0MemKernelCopyLnxWorker()+0x12: redundant CLD
make[4]: *** [/nix/store/xjz5wdr0pkiyln3gv0dz2nlbf7484wfs-linux-5.3.1-dev/lib/modules/5.3.1/source/scripts/Makefile.build:281: /build/install/src/vboxguest-6.0.10/vboxguest/r0drv/linux/mp-r0drv-linux.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/xjz5wdr0pkiyln3gv0dz2nlbf7484wfs-linux-5.3.1-dev/lib/modules/5.3.1/source/Makefile:1624: _module_/build/install/src/vboxguest-6.0.10/vboxguest] Error 2
make[2]: *** [/nix/store/xjz5wdr0pkiyln3gv0dz2nlbf7484wfs-linux-5.3.1-dev/lib/modules/5.3.1/source/Makefile:179: sub-make] Error 2
```

@wkral This looks like we're missing a patch similar to the one in https://github.com/NixOS/nixpkgs/pull/69323.
