From: "equalunique" <equalunique@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: avr/pgmspace.h: No such file or directory
Date: Sat, 30 Dec 2017 03:13:20 +0000
Message-ID: <30249.c354524301@nixpkgs.nixlore.dev>
In-Reply-To: <30249@nixpkgs.nixlore.dev>
References: <30249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30249#issuecomment-354524301
X-GitHub-Login: equalunique
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see shell.nix in the qmk_firmware folder, but even after running nix-shell, I still have the same problem.

The required file appears to be there...
```
[evan@e465:~/qmk_firmware]$ ls /nix/store/32y0hxf1dydh8vzwa9xsh3jfs23wp5dw-avr-libc-2.0.0/avr/include/avr/pgmspace.h 
/nix/store/32y0hxf1dydh8vzwa9xsh3jfs23wp5dw-avr-libc-2.0.0/avr/include/avr/pgmspace.h
```

...but is missing during compilation?
```
[nix-shell:~/qmk_firmware]$ sudo make xd75:default:dfu
[sudo] password for evan: 
QMK Firmware 0.5.200
Making xd75 with keymap default and target dfu

avr-gcc (GCC) 5.4.0
Copyright (C) 2015 Free Software Foundation, Inc.
This is free software; see the source for copying conditions.  There is NO
warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.

Compiling: keyboards/xd75/xd75.c                                                                   In file included from keyboards/xd75/xd75.h:19:0,
                 from keyboards/xd75/xd75.c:16:
./quantum/quantum.h:20:26: fatal error: avr/pgmspace.h: No such file or directory
compilation terminated.
 [ERRORS]
 | 
 | 
 | 
make[1]: *** [tmk_core/rules.mk:360: .build/obj_xd75_default/keyboards/xd75/xd75.o] Error 1
Make finished with errors
make: *** [Makefile:543: xd75:default:dfu] Error 1
```
