From: "tg-x" <tg-x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Arduino: binaries installed through Boards Manager fail to run
Date: Wed, 04 Dec 2019 23:15:16 +0000
Message-ID: <73965.c561885005@nixpkgs.nixlore.dev>
In-Reply-To: <73965@nixpkgs.nixlore.dev>
References: <73965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73965#issuecomment-561885005
X-GitHub-Login: tg-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for the `Arduino AVR Boards` package it looks like this:

```
> ~/.arduino15/packages/arduino/tools/avr-gcc/7.3.0-atmel3.6.1-arduino5/bin/avr-gcc                                                                                                                                              
zsh: no such file or directory: ~/.arduino15/packages/arduino/tools/avr-gcc/7.3.0-atmel3.6.1-arduino5/bin/avr-gcc
```

```
> ldd ~/.arduino15/packages/arduino/tools/avr-gcc/7.3.0-atmel3.6.1-arduino5/bin/avr-gcc                                                                                                                                          
        linux-vdso.so.1 (0x00007ffe11fb4000)                                                                                                                                                                                      
        libm.so.6 => /nix/store/h0p0h3rh1q4i2yavzm3yqi716s9yaj2f-glibc-2.27/lib/libm.so.6 (0x00007f145d6f4000)                                                                                                                    
        libc.so.6 => /nix/store/h0p0h3rh1q4i2yavzm3yqi716s9yaj2f-glibc-2.27/lib/libc.so.6 (0x00007f145d53e000)                                                                                                                    
        /lib64/ld-linux-x86-64.so.2 => /nix/store/h0p0h3rh1q4i2yavzm3yqi716s9yaj2f-glibc-2.27/lib64/ld-linux-x86-64.so.2 (0x00007f145d88c000)
```

then running `patchelf --set-interpreter` for all the binaries fixes this:

```
for bin in ~/.arduino15/packages/arduino/tools/avr-gcc/7.3.0-atmel3.6.1-arduino5/avr/bin/* ~/.arduino15/packages/arduino/tools/avr-gcc/7.3.0-atmel3.6.1-arduino5/avr/bin/*; do
  ld=$(ldd $bin | awk '/ld-linux/{print $3}')
  if [ "$ld" -ne "" ]; then patchelf --set-interpreter "$ld" "$bin"; fi
done
```
