From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add microscheme
Date: Mon, 16 Feb 2015 18:35:08 +0000
Message-ID: <6342.c74553360@nixpkgs.nixlore.dev>
In-Reply-To: <6342@nixpkgs.nixlore.dev>
References: <6342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6342#issuecomment-74553360
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

# Context

Everything is now ok.

The PR on microscheme has been merged so I updated this derivation with the latest code. 

# Steps

Installing the derivation in my user environment:

``` sh
# tony at dagobah in ~/repo/perso/nixpkgs on git:add-microscheme x [19:21:38]
$ nix-env -f . -i microscheme
installing ‘microscheme-2015-02-04’
these derivations will be built:
/nix/store/y58vxwwjj9xg3a9s4g45igww00416h4i-microscheme-2015-02-04.drv
building path (s) ‘/nix/store/bj3n81zyq6v38d9ddhl6mhizw3licyi0-microscheme-2015-02-04’
unpacking sources
unpacking source archive /nix/store/kybbnwqzbbg4bc4h0hsz9ss99qkyy455-microscheme-2f14781
source root is microscheme-2f14781
patching sources
configuring
no configure script, doing nothing
building
make flags: SHELL=/nix/store/nynw3i86jq35hy8sqfxfnqrz2zdmz56s-bash-4.3-p33/bin/bash
building hexify
echo "// Hexified internal microscheme files." > src/assembly_hex.c
xxd -i src/preamble.s >> src/assembly_hex.c
echo "// Hexified internal microscheme files." > src/microscheme_hex.c
xxd -i src/primitives.ms >> src/microscheme_hex.c
xxd -i src/stdlib.ms >> src/microscheme_hex.c
building build
gcc -ggdb -std=gnu99 -Wall -Wextra -o microscheme src/*.c
installing
building install
install -m755 ./microscheme /nix/store/bj3n81zyq6v38d9ddhl6mhizw3licyi0-microscheme-2015-02-04/bin
post-installation fixup
patching ELF executables and libraries in /nix/store/bj3n81zyq6v38d9ddhl6mhizw3licyi0-microscheme-2015-02-04
/nix/store/bj3n81zyq6v38d9ddhl6mhizw3licyi0-microscheme-2015-02-04/bin/.microscheme-wrapped
/nix/store/bj3n81zyq6v38d9ddhl6mhizw3licyi0-microscheme-2015-02-04/bin/microscheme
not an ELF executable
gzipping man pages in /nix/store/bj3n81zyq6v38d9ddhl6mhizw3licyi0-microscheme-2015-02-04
stripping (with flags -S) in /nix/store/bj3n81zyq6v38d9ddhl6mhizw3licyi0-microscheme-2015-02-04/bin
strip:/nix/store/bj3n81zyq6v38d9ddhl6mhizw3licyi0-microscheme-2015-02-04/bin/microscheme: File format not recognized
patching script interpreter paths in /nix/store/bj3n81zyq6v38d9ddhl6mhizw3licyi0-microscheme-2015-02-04
building path (s) ‘/nix/store/bsas873iq41vrwg6dl1d0cjhhdwfxqpa-user-environment’
created 6348 symlinks in user environment
```

And looking at the runtime dependencies, we have what we want:

``` sh
# tony at dagobah in ~/repo/perso/nixpkgs on git:add-microscheme o [19:23:59]
$ nix-store -qR $ (which microscheme)
...
/nix/store/khd56lwgqk5n1jm9y2gysabcp5n6qnb7-avrdude-6.1
/nix/store/jkfcv5fansqzixg27b5znr6qa5jf36qw-gnused-4.2.2
/nix/store/xjxvfdx5awyjhv0zzah35h401f094fbv-avr-gcc-libc
/nix/store/bj3n81zyq6v38d9ddhl6mhizw3licyi0-microscheme-2015-02-04
```

And indeed, uploading a sample blink.ms works:

``` sh
# tony at dagobah in ~/repo/perso/nixpkgs on git:add-microscheme o [19:23:22]
$ microscheme -m UNO -d /dev/ttyACM0 -auc blink.ms
Microscheme 0.8, (C) Ryan Suchocki
>> Treeshaker: After 4 rounds: 84 globals purged! 22 bytes will be reserved.
>> 18 lines compiled OK
>> Assembling...
>> Uploading...

avrdude: AVR device initialized and ready to accept instructions

Reading | ################################################## | 100% 0.01s

avrdude: Device signature = 0x1e950f
avrdude: reading input file "/home/tony/repo/perso/microscheme/examples/BLINK.hex"
avrdude: writing flash (2080 bytes):

Writing | ################################################## | 100% 0.35s

avrdude: 2080 bytes of flash written

avrdude: safemode: Fuses OK (E:00, H:00, L:00)

avrdude done.  Thank you.

>> Cleaning Up...
>> Finished.
```

Great news!

Cheers,
