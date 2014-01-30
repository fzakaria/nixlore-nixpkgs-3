From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: avr-gcc-libc fails to compile
Date: Thu, 30 Jan 2014 07:30:20 +0000
Message-ID: <1630.c33665718@nixpkgs.nixlore.dev>
In-Reply-To: <1630@nixpkgs.nixlore.dev>
References: <1630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1630#issuecomment-33665718
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The relevant part is this one, I guess:
```
/tmp/nix-build-avr-gcc-libc.drv-3/gcc-4.6.3/obj-avr/./gcc/xgcc -B/tmp/nix-build-avr-gcc-libc.drv-3/gcc-4.6.3/obj-avr/./gcc/ -B/nix/store/ybj37084s2f71bkh3a1qm7id7krvcq20-avr-gcc-libc/avr/bin/ -B/nix/store/ybj37084s2f71bkh3a1qm7id7krvcq20-avr-gcc-libc/avr/lib/ -isystem /nix/store/ybj37084s2f71bkh3a1qm7id7krvcq20-avr-gcc-libc/avr/include -isystem /nix/store/ybj37084s2f71bkh3a1qm7id7krvcq20-avr-gcc-libc/avr/sys-include    -g -O2 -mmcu=avr25 -O2  -g -O2 -DIN_GCC -DCROSS_DIRECTORY_STRUCTURE  -W -Wall -Wwrite-strings -Wcast-qual -Wstrict-prototypes -Wmissing-prototypes -Wold-style-definition  -isystem ./include  -DDF=SF -Dinhibit_libc -mcall-prologues -Os -g  -DIN_LIBGCC2 -D__GCC_FLOAT_NOT_NEEDED -fno-stack-protector -Dinhibit_libc  -I. -I. -I../../.././gcc -I../../../../libgcc -I../../../../libgcc/. -I../../../../libgcc/../gcc -I../../../../libgcc/../include   -DUSE_EMUTLS -o _absvhi2.o -MT _absvhi2.o -MD -MP -MF _absvhi2.dep -DL_absvsi2 -c ../../../../libgcc/../gcc/libgcc2.c  \
    -DLIBGCC2_UNITS_PER_WORD=2
../../../../libgcc/../gcc/libgcc2.c: In function '__absvhi2':
../../../../libgcc/../gcc/libgcc2.c:233:1: internal compiler error: Segmentation fault
Please submit a full bug report,
with preprocessed source if appropriate.
See <http://gcc.gnu.org/bugs.html> for instructions.
```
