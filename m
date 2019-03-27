From: "AerialX" <AerialX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] TI MSP430 cross compiling
Date: Wed, 27 Mar 2019 05:18:19 +0000
Message-ID: <58330.c476979853@nixpkgs.nixlore.dev>
In-Reply-To: <58330@nixpkgs.nixlore.dev>
References: <58330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58330#issuecomment-476979853
X-GitHub-Login: AerialX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Still, why isn't the newlib that comes with gcc no good?

so the way it works is for example, `gcc -mmcu=msp430f5513` will:
- pull in `msp430f5513.ld` as a linker script from library search path
- define `__MSP430F5513__`, for which there's a massive `#elif` in `msp430.h` that will make it `#include "msp430f5513.h"`.
- If you do not have these linker scripts in your environment, compilation with the `-mmcu=` flag will fail due to the missing file.

These headers/ldscripts contain symbols specific to the features and memory map of that specific mcu - there are about 700+ models. These files are not distributed as part of gcc nor newlib, but are a pretty standard part of the dev environment for any project targeting these parts.

newlib+gcc still cover all the standard libc headers and crt etc.
