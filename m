From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 5.1.26 -> 5.2.0
Date: Wed, 15 Nov 2017 15:10:10 +0000
Message-ID: <31037.c344621807@nixpkgs.nixlore.dev>
In-Reply-To: <31037@nixpkgs.nixlore.dev>
References: <31037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31037#issuecomment-344621807
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not work with kernel 4.14 though

```
 CC [M]  /tmp/nix-build-virtualbox-modules-5.2.0-4.14.drv-0/virtualbox-5.2.0-modsrc/vboxnetadp/VBoxNetAdp.o
/tmp/nix-build-virtualbox-modules-5.2.0-4.14.drv-0/virtualbox-5.2.0-modsrc/vboxnetflt/linux/VBoxNetFlt-linux.c: In function 'vboxNetFltLinuxSkBufFromSG':
/tmp/nix-build-virtualbox-modules-5.2.0-4.14.drv-0/virtualbox-5.2.0-modsrc/vboxnetflt/linux/VBoxNetFlt-linux.c:741:24: error: 'SKB_GSO_UDP' undeclared (first use in this function)
             fGsoType = SKB_GSO_UDP;
                        ^~~~~~~~~~~
/tmp/nix-build-virtualbox-modules-5.2.0-4.14.drv-0/virtualbox-5.2.0-modsrc/vboxnetflt/linux/VBoxNetFlt-linux.c:741:24: note: each undeclared identifier is reported only once for each function it appears in
In file included from /nix/store/p4jbgdq7wgq8hyvj2q9y8qfxhvd7jzir-virtualbox-5.2.0-modsrc/vboxnetflt/include/iprt/types.h:29:0,
                 from /nix/store/p4jbgdq7wgq8hyvj2q9y8qfxhvd7jzir-virtualbox-5.2.0-modsrc/vboxnetflt/r0drv/linux/the-linux-kernel.h:34,
                 from /tmp/nix-build-virtualbox-modules-5.2.0-4.14.drv-0/virtualbox-5.2.0-modsrc/vboxnetflt/linux/VBoxNetFlt-linux.c:24:
/tmp/nix-build-virtualbox-modules-5.2.0-4.14.drv-0/virtualbox-5.2.0-modsrc/vboxnetflt/linux/VBoxNetFlt-linux.c: In function 'vboxNetFltLinuxCanForwardAsGso':
/tmp/nix-build-virtualbox-modules-5.2.0-4.14.drv-0/virtualbox-5.2.0-modsrc/vboxnetflt/linux/VBoxNetFlt-linux.c:1276:53: error: 'SKB_GSO_UDP' undeclared (first use in this function)
     if (RT_UNLIKELY( skb_shinfo(pSkb)->gso_type & ~(SKB_GSO_UDP | SKB_GSO_DODGY | SKB_GSO_TCPV6 | SKB_GSO_TCPV4) ))
                                                     ^
/nix/store/p4jbgdq7wgq8hyvj2q9y8qfxhvd7jzir-virtualbox-5.2.0-modsrc/vboxnetflt/include/iprt/cdefs.h:1631:53: note: in definition of macro 'RT_UNLIKELY'
 #  define RT_UNLIKELY(expr)     __builtin_expect(!!(expr), 0)
                                                     ^~~~
/tmp/nix-build-virtualbox-modules-5.2.0-4.14.drv-0/virtualbox-5.2.0-modsrc/vboxnetflt/linux/VBoxNetFlt-linux.c: In function 'vboxNetFltLinuxForwardToIntNetInner':
/tmp/nix-build-virtualbox-modules-5.2.0-4.14.drv-0/virtualbox-5.2.0-modsrc/vboxnetflt/linux/VBoxNetFlt-linux.c:1526:47: error: 'SKB_GSO_UDP' undeclared (first use in this function)
         if (   (skb_shinfo(pBuf)->gso_type & (SKB_GSO_UDP | SKB_GSO_TCPV6 | SKB_GSO_TCPV4))
                                               ^~~~~~~~~~~
  CC [M]  /tmp/nix-build-virtualbox-modules-5.2.0-4.14.drv-0/virtualbox-5.2.0-modsrc/vboxdrv/SUPDrv.o
make[4]: *** [/nix/store/dpx61jja08dd9pnni9s6a024r28fagwi-linux-4.14-dev/lib/modules/4.14.0/source/scripts/Makefile.build:314: /tmp/nix-build-virtualbox-modules-5.2.0-4.14.drv-0/virtualbox-5.2.0-modsrc/vboxnetflt/linux/VBoxNetFlt-linux.o] Error 1
```

Edit: Looks like this is it https://www.virtualbox.org/ticket/17267
