From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsa-firmware: enable cross compilation
Date: Fri, 28 Jun 2019 00:22:59 +0000
Message-ID: <63866.r255537060@nixpkgs.nixlore.dev>
In-Reply-To: <63866@nixpkgs.nixlore.dev>
References: <63866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63866#pullrequestreview-255537060
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

For my host system it builds fine but cross compiling fails:
```
builder for '/nix/store/gb1blacz8nlm8srjznpl7njspq74g51z-alsa-firmware-1.0.29-aarch64-unknown-linux-gnu.drv' failed with exit code 2; last 10 log lines:
  make[1]: Leaving directory '/build/alsa-firmware-1.0.29/korg1212'
  Making all in maestro3
  make[1]: Entering directory '/build/alsa-firmware-1.0.29/maestro3'
  aarch64-unknown-linux-gnu-gcc -DPACKAGE_NAME=\"alsa-firmware\" -DPACKAGE_TARNAME=\"alsa-firmware\" -DPACKAGE_VERSION=\"1.0.29\" -DPACKAGE_STRING=\"alsa-firmware\ 1.0.29\" -DPACKAGE_BUGREPORT=\"\" -DPACKAGE_URL=\"\" -DSTDC_HEADERS=1 -DPAC
KAGE=\"alsa-firmware\" -DVERSION=\"1.0.29\" -I.     -g -O2 -c -o fw_writer.o fw_writer.c
  aarch64-unknown-linux-gnu-gcc  -g -O2   -o fw_writer fw_writer.o  
  ./fw_writer
  /nix/store/x6b81sfmbmkmcyqp2rmk6jgsmzvyrjj0-bash-4.4-p23/bin/bash: ./fw_writer: cannot execute binary file: Exec format error
  make[1]: *** [Makefile:612: maestro3_assp_kernel.fw] Error 126
  make[1]: Leaving directory '/build/alsa-firmware-1.0.29/maestro3'
  make: *** [Makefile:361: all-recursive] Error 1
[0 built (1 failed)]
error: build of '/nix/store/gb1blacz8nlm8srjznpl7njspq74g51z-alsa-firmware-1.0.29-aarch64-unknown-linux-gnu.drv' failed
```

Looks like you need to do the same for `fw_writer` as for `tobin`.
