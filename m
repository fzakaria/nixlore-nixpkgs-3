From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: icu-config package reports wrong location for --incpkgdatafile
Date: Wed, 16 Oct 2019 21:22:34 +0000
Message-ID: <71142.c542897263@nixpkgs.nixlore.dev>
In-Reply-To: <71142@nixpkgs.nixlore.dev>
References: <71142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71142#issuecomment-542897263
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It apparently causes _something_ to fail to build.

```
gcc -O2  -fPIC -L.  -L../../lib -L../../libdaemon/client -L../../daemons/dmeventd -Wl,-z,relro,-z,now -pie -fPIE -Wl,--export-dynamic dmeventd.o \
        -o dmeventd -ldl -ldevmapper-event ../../device_mapper/libdevice-mapper.a ../../base/libbase.a   -L/nix/store/im7c1x1j0s0q7z4fwl77r0dksx3yhapa-systemd-243-lib/lib -ludev -L/nix/store/ly4sl9gs23bdkwkf4p7jf07jlbdzdj8b-util-linux-2.33.2/lib -lblkid  -lm -lpthread -lm
make[3]: Entering directory '/build/firefox-60.4.0/obj/config'
backend.mk:2160: warning: overriding recipe for target '../dist/system_wrappers/pixman.h'
backend.mk:1278: warning: ignoring old recipe for target '../dist/system_wrappers/pixman.h'
mkdir -p '.deps/'
gcc.compile.c++ bin.v2/libs/filesystem/build/gcc-8.3.0/release/threading-multi/path_traits.o
gcc: error: ../../device_mapper/libdevice-mapper.a: No such file or directory
make[2]: *** [Makefile:63: dmeventd] Error 1
make[2]: Leaving directory '/build/lvm2/daemons/dmeventd'
make[1]: *** [../make.tmpl:363: dmeventd.device-mapper] Error 2
make[1]: Leaving directory '/build/lvm2/daemons'
make: *** [make.tmpl:363: daemons.device-mapper] Error 2
/nix/store/qy6rb8p4fg1p3xfw0g6wz6iirxbdxizp-gcc-wrapper-8.3.0/bin/gcc -std=gnu99 -o host_nsinstall.o -c  -DXP_UNIX -freorder-blocks -O3 -DNDEBUG=1 -DTRIMMED=1 -D_UNICODE -DUNICODE -I/build/firefox-60.4.0/config -I/build/firefox-60.4.0/obj/config -I/build/firefox-60.4.0/obj/dist/include -MD -MP -MF .deps/host_nsinstall.o.pp  /build/firefox-60.4.0/config/nsinstall.c
builder for '/nix/store/ywb4gvm86idl0v0613msaq6si5jifmv7-lvm2-2.03.01.drv' failed with exit code 2
cannot build derivation '/nix/store/ba0ks2s659q70f2912ly5i7qvzrvar00-dmraid-1.0.0.rc16.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/c7xqyxczarkmpqbbc9fyb23hf39f7g16-libblockdev-2.23.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/dn0kbhma3c5aia7i7n0lc0yrc3q0z1s5-udisks-2.8.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bhklknjl5fa94gpfcjibsdymzyp7gj23-dbus-1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/n4h32x5wiyzaajphglc5kr1xynbjww3p-hwdb.bin.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3776q1l2z83m5wd49x1hivwmrl6ic380-system-generators.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7pm0d9587ngscmsmdrb0agnkk6l6nkg4-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9d5p76qmdm6zz085kmdxi4wicw1mdr8w-system-shutdown.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7c4ndqpcnp0p9821p7r8v0zad50il821-system-units.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/51d0x21rf4mizfgwks0zbjq9r9xb00hb-udev-rules.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0vygq19zy4gcvw39j46ww37v89df4zfc-user-units.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vl5h3m7rv18vpfbmzhm1xfpj97m0ccp1-nixos-system-apophenia-20.03.git.fcdbe74.drv': 1 dependencies couldn't be built
error: build of '/nix/store/vl5h3m7rv18vpfbmzhm1xfpj97m0ccp1-nixos-system-apophenia-20.03.git.fcdbe74.drv' failed
```

I'm lost.
