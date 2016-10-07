From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Simavr 1.3
Date: Fri, 07 Oct 2016 15:27:48 +0000
Message-ID: <15961.c252282994@nixpkgs.nixlore.dev>
In-Reply-To: <15961@nixpkgs.nixlore.dev>
References: <15961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15961#issuecomment-252282994
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did master change drastically since this PR was created? I'm getting build failure:

```
$ nix-build -A simavr  # on master (0e69fb2f196d553e1db04aff46f50868aec42424)
...
LD obj-x86_64-unknown-linux-gnu/charlcd.elf
charlcd done
make[2]: Leaving directory '/tmp/nix-build-simavr-1.3.drv-0/simavr-51d5fa69f9bc3d62941827faec02f8fbc7e187ab-src/examples/board_hd77480'
make[2]: Entering directory '/tmp/nix-build-simavr-1.3.drv-0/simavr-51d5fa69f9bc3d62941827faec02f8fbc7e187ab-src/examples/board_simduino'
AVR-CC atmega328p_dummy_blinky.c
    339      66       6     411     19b atmega328p_dummy_blinky.axf
../parts/uart_pty.c: In function 'uart_pty_thread':
../parts/uart_pty.c:215:23: warning: ignoring return value of 'write', declared with attribute warn_unused_result [-Wunused-result]
     TRACE(size_t r =) write(p->port[ti].s, buffer, len);
                       ^
../parts/uart_pty.c: In function 'uart_pty_connect':
../parts/uart_pty.c:319:3: warning: ignoring return value of 'system', declared with attribute warn_unused_result [-Wunused-result]
   system(cmd);
   ^
simduino.c: In function 'avr_special_init':
simduino.c:69:2: warning: ignoring return value of 'ftruncate', declared with attribute warn_unused_result [-Wunused-result]
  (void)ftruncate(flash_data->avr_flash_fd, avr->flashend + 1);
  ^
CC simduino.c
CC ../parts/uart_pty.c
LD obj-x86_64-unknown-linux-gnu/simduino.elf
simduino done
rm atmega328p_dummy_blinky.axf
make[2]: Leaving directory '/tmp/nix-build-simavr-1.3.drv-0/simavr-51d5fa69f9bc3d62941827faec02f8fbc7e187ab-src/examples/board_simduino'
make[2]: Entering directory '/tmp/nix-build-simavr-1.3.drv-0/simavr-51d5fa69f9bc3d62941827faec02f8fbc7e187ab-src/examples/board_i2ctest'
AVR-CC atmega1280_i2ctest.c
CC i2ctest.c
CC ../../examples/parts/i2c_eeprom.c
LD obj-x86_64-unknown-linux-gnu/i2ctest.elf
   1147      16      12    1175     497 atmega1280_i2ctest.axf
i2ctest done
make[2]: Leaving directory '/tmp/nix-build-simavr-1.3.drv-0/simavr-51d5fa69f9bc3d62941827faec02f8fbc7e187ab-src/examples/board_i2ctest'
make[2]: Entering directory '/tmp/nix-build-simavr-1.3.drv-0/simavr-51d5fa69f9bc3d62941827faec02f8fbc7e187ab-src/examples/board_ledramp'
AVR-CC atmega48_ledramp.c
   1841      32      11    1884     75c atmega48_ledramp.axf
CC ../parts/button.c
CC ledramp.c
LD obj-x86_64-unknown-linux-gnu/ledramp.elf
ledramp done
make[2]: Leaving directory '/tmp/nix-build-simavr-1.3.drv-0/simavr-51d5fa69f9bc3d62941827faec02f8fbc7e187ab-src/examples/board_ledramp'
make[1]: Leaving directory '/tmp/nix-build-simavr-1.3.drv-0/simavr-51d5fa69f9bc3d62941827faec02f8fbc7e187ab-src/examples'
builder for ‘/nix/store/0yw5ad53c8sdxd7g0j86kadlm7isw5m1-simavr-1.3.drv’ failed with exit code 2
error: build of ‘/nix/store/0yw5ad53c8sdxd7g0j86kadlm7isw5m1-simavr-1.3.drv’ failed
```
