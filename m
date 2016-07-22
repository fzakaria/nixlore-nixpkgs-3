From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arduino: 1.0.6 -> 1.6.9
Date: Fri, 22 Jul 2016 18:56:23 +0000
Message-ID: <17060.c234627026@nixpkgs.nixlore.dev>
In-Reply-To: <17060@nixpkgs.nixlore.dev>
References: <17060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17060#issuecomment-234627026
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 32-bit build fails on Hydra.

Full log: https://hydra.nixos.org/build/37929938/nixlog/1/raw

Tail of log:

```
...
unzip:
     [echo] Unzipping ./liblistSerials-1.1.0.zip into folder linux
     [copy] Copying 1 file to /tmp/nix-build-arduino-1.6.9.drv-0/Arduino-1.6.9-src/build/linux/work/lib

linux32-build:

linux-jvm-noop:
    [mkdir] Created dir: /tmp/nix-build-arduino-1.6.9.drv-0/Arduino-1.6.9-src/build/linux/arduino-builder-linux32

untar-unzip-check:

untar-unzip-download:
      [get] Getting: http://downloads.arduino.cc/tools/arduino-builder-linux32-1.3.18.tar.bz2
      [get] To: /tmp/nix-build-arduino-1.6.9.drv-0/Arduino-1.6.9-src/build/arduino-builder-linux32-1.3.18.tar.bz2
      [get] Error getting http://downloads.arduino.cc/tools/arduino-builder-linux32-1.3.18.tar.bz2 to /tmp/nix-build-arduino-1.6.9.drv-0/Arduino-1.6.9-src/build/arduino-builder-linux32-1.3.18.tar.bz2

untar-unzip-checksum:
     [echo] Testing checksum of "./arduino-builder-linux32-1.3.18.tar.bz2"
 [checksum] Could not find file /tmp/nix-build-arduino-1.6.9.drv-0/Arduino-1.6.9-src/build/arduino-builder-linux32-1.3.18.tar.bz2 to generate checksum for.

BUILD FAILED
/tmp/nix-build-arduino-1.6.9.drv-0/Arduino-1.6.9-src/build/build.xml:104: The following error occurred while executing this line:
/tmp/nix-build-arduino-1.6.9.drv-0/Arduino-1.6.9-src/build/build.xml:731: The following error occurred while executing this line:
/tmp/nix-build-arduino-1.6.9.drv-0/Arduino-1.6.9-src/build/build.xml:833: Could not find file /tmp/nix-build-arduino-1.6.9.drv-0/Arduino-1.6.9-src/build/arduino-builder-linux32-1.3.18.tar.bz2 to generate checksum for.

Total time: 20 seconds
builder for ‘/nix/store/z9i1q4634sfl12hard3qkjzsy9xs87pd-arduino-1.6.9.drv’ failed with exit code 1
```
