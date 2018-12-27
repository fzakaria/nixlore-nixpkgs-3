From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lvm2: disable parallel building
Date: Thu, 27 Dec 2018 11:28:28 +0000
Message-ID: <52597.c450133764@nixpkgs.nixlore.dev>
In-Reply-To: <52597@nixpkgs.nixlore.dev>
References: <52597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52597#issuecomment-450133764
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I repeatedly saw the same failure on x86_64 after #51756 was merged.

```
        [LN] libdevmapper-event.so.1.02
    gcc -O2  -fPIC -L.  -L../../lib -L../../libdaemon/client -L../../daemons/dmeventd -Wl,-z,relro,-z,now -pie -fPIE -Wl,--export-dynamic dmeventd.o \
            -o dmeventd -ldl -ldevmapper-event ../../device_mapper/libdevice-mapper.a ../../base/libbase.a   -L/nix/store/7dji5f2fw6pac65xh9phsx4kx8mc514x-systemd-239-lib/lib -ludev -L/nix/store/36hhdwcs76jlaqgr2qdddsnwlbfh11l7-util-linux-2.33/lib -lblkid  -lm -lpthread -lm
    gcc: error: ../../device_mapper/libdevice-mapper.a: No such file or directory
    make[2]: *** [Makefile:63: dmeventd] Error 1
    make[2]: Leaving directory '/build/lvm2/daemons/dmeventd'
    make[1]: *** [../make.tmpl:363: dmeventd.device-mapper] Error 2
    make[1]: Leaving directory '/build/lvm2/daemons'
    make: *** [make.tmpl:363: daemons.device-mapper] Error 2
    builder for '/nix/store/4cp2767c3m2w8j8l5ndv71irj5xkg9mz-lvm2-2.03.01.drv' failed with exit code 2
```
