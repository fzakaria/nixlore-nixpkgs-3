From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: platformio fails to upload
Date: Wed, 08 Nov 2017 10:19:09 +0000
Message-ID: <31136.c342773329@nixpkgs.nixlore.dev>
In-Reply-To: <31136@nixpkgs.nixlore.dev>
References: <31136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31136#issuecomment-342773329
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok then. I still have the error. Did the following:
1. `rm -rf ~/.platformio`
2. `sudo nixos-rebuild switch --upgrade`
3. `platformio run -t upload` inside of an platformio project folder. The following is the result:
```
******************************************************************************************************************************************************************************************************
If you like PlatformIO, please:
- follow us on Twitter to stay up-to-date on the latest project news > https://twitter.com/PlatformIO_Org
- star it on GitHub > https://github.com/platformio/platformio
- try PlatformIO IDE for IoT development > http://platformio.org/platformio-ide
- donate to keep PlatformIO alive! > http://platformio.org/donate
******************************************************************************************************************************************************************************************************

[Wed Nov  8 11:13:28 2017] Processing nanoatmega328 (platform: atmelavr, board: nanoatmega328, framework: arduino)
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
The platform 'atmelavr' has not been installed yet. Would you like to install it now? [y/N]: y
Installing framework-arduinoavr package:
Downloading  [####################################]  100%
Unpacking  [####################################]  100%
Installing tool-avrdude package:
Downloading  [####################################]  100%
Unpacking  [####################################]  100%
Installing tool-scons package:
Downloading  [####################################]  100%
Unpacking  [####################################]  100%
Installing toolchain-atmelavr package:
Downloading  [####################################]  100%          
Unpacking  [####################################]  100%          
BeforeUpload(["upload"], [".pioenvs/nanoatmega328/firmware.hex"])
Looking for upload port/disk...

Warning! Please install `99-platformio-udev.rules` and check that your board's PID and VID are listed in the rules.
https://raw.githubusercontent.com/platformio/platformio/develop/scripts/99-platformio-udev.rules

Auto-detected: /dev/ttyUSB0
"/home/wucke13/.platformio/packages/tool-avrdude/avrdude" -v -p atmega328p -C "/home/wucke13/.platformio/packages/tool-avrdude/avrdude.conf" -c arduino -b 57600 -P "/dev/ttyUSB0" -D -U flash:w:.pioenvs/nanoatmega328/firmware.hex:i
/home/wucke13/.platformio/packages/tool-avrdude/avrdude: error while loading shared libraries: libreadline.so.6: cannot open shared object file: No such file or directory
scons: *** [upload] Error 127
==================================================================================== [ ERROR ] Took 16.29 seconds ====================================================================================
❯❯❯ avrdude -v -p atmega328p -C "/home/wucke13/.platformio/packages/tool-avrdude/avrdude.conf" -c arduino -b 57600 -P "/dev/ttyUSB0" -D -U flash:w:.pioenvs/nanoatmega328/firmware.hex:i

avrdude: Version 6.3, compiled on Feb 16 2016 at 21:30:04
         Copyright (c) 2000-2005 Brian Dean, http://www.bdmicro.com/
         Copyright (c) 2007-2014 Joerg Wunsch

         System wide configuration file is "/home/wucke13/.platformio/packages/tool-avrdude/avrdude.conf"
         User configuration file is "/home/wucke13/.avrduderc"
         User configuration file does not exist or is not a regular file, skipping

         Using Port                    : /dev/ttyUSB0
         Using Programmer              : arduino
         Overriding Baud Rate          : 57600
         AVR Part                      : ATmega328P
         Chip Erase delay              : 9000 us
         PAGEL                         : PD7
         BS2                           : PC2
         RESET disposition             : dedicated
         RETRY pulse                   : SCK
         serial program mode           : yes
         parallel program mode         : yes
         Timeout                       : 200
         StabDelay                     : 100
         CmdexeDelay                   : 25
         SyncLoops                     : 32
         ByteDelay                     : 0
         PollIndex                     : 3
         PollValue                     : 0x53
         Memory Detail                 :

                                  Block Poll               Page                       Polled
           Memory Type Mode Delay Size  Indx Paged  Size   Size #Pages MinW  MaxW   ReadBack
           ----------- ---- ----- ----- ---- ------ ------ ---- ------ ----- ----- ---------
           eeprom        65    20     4    0 no       1024    4      0  3600  3600 0xff 0xff
           flash         65     6   128    0 yes     32768  128    256  4500  4500 0xff 0xff
           lfuse          0     0     0    0 no          1    0      0  4500  4500 0x00 0x00
           hfuse          0     0     0    0 no          1    0      0  4500  4500 0x00 0x00
           efuse          0     0     0    0 no          1    0      0  4500  4500 0x00 0x00
           lock           0     0     0    0 no          1    0      0  4500  4500 0x00 0x00
           calibration    0     0     0    0 no          1    0      0     0     0 0x00 0x00
           signature      0     0     0    0 no          3    0      0     0     0 0x00 0x00

         Programmer Type : Arduino
         Description     : Arduino
         Hardware Version: 2
         Firmware Version: 1.16
         Vtarget         : 0.0 V
         Varef           : 0.0 V
         Oscillator      : Off
         SCK period      : 0.1 us

avrdude: AVR device initialized and ready to accept instructions

Reading | ################################################## | 100% 0.00s

avrdude: Device signature = 0x1e950f (probably m328p)
avrdude: safemode: hfuse reads as 0
avrdude: safemode: efuse reads as 0
avrdude: reading input file ".pioenvs/nanoatmega328/firmware.hex"
avrdude: writing flash (1810 bytes):

Writing | ################################################## | 100% 0.59s

avrdude: 1810 bytes of flash written
avrdude: verifying flash memory against .pioenvs/nanoatmega328/firmware.hex:
avrdude: load data flash data from input file .pioenvs/nanoatmega328/firmware.hex:
avrdude: input file .pioenvs/nanoatmega328/firmware.hex contains 1810 bytes
avrdude: reading on-chip flash data:

Reading | ################################################## | 100% 0.45s

avrdude: verifying ...
avrdude: 1810 bytes of flash verified

avrdude: safemode: hfuse reads as 0
avrdude: safemode: efuse reads as 0
avrdude: safemode: Fuses OK (E:00, H:00, L:00)

avrdude done.  Thank you.
```
So, the very same command does work on the avrdude binary provided by the nixpkgs, but not on the binary downloaded by platformio.
