From: "brodul" <brodul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ino/arduino-core fails to build binaries
Date: Mon, 27 Oct 2014 19:04:40 +0000
Message-ID: <4688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4688
X-GitHub-Login: brodul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
brodul:beep/ $ ino build                                                                                                                                     [19:57:01]
Searching for Board description file (boards.txt) ... /nix/store/9anh71g9nc4na08cv2d655l8d8f8az44-arduino-core/share/arduino/hardware/arduino/boards.txt
Searching for Arduino lib version file (version.txt) ... /nix/store/9anh71g9nc4na08cv2d655l8d8f8az44-arduino-core/share/arduino/lib/version.txt
Detecting Arduino software version ...  1.0.6 (1.0.6)
Searching for Arduino core library ... /nix/store/9anh71g9nc4na08cv2d655l8d8f8az44-arduino-core/share/arduino/hardware/arduino/cores/arduino
Searching for Arduino standard libraries ... /nix/store/9anh71g9nc4na08cv2d655l8d8f8az44-arduino-core/share/arduino/libraries
Searching for Arduino variants directory ... /nix/store/9anh71g9nc4na08cv2d655l8d8f8az44-arduino-core/share/arduino/hardware/arduino/variants
Searching for make ... /run/current-system/sw/bin/make
Searching for avr-gcc ... /nix/store/9anh71g9nc4na08cv2d655l8d8f8az44-arduino-core/share/arduino/hardware/tools/avr/bin/avr-gcc
Searching for avr-g++ ... /nix/store/9anh71g9nc4na08cv2d655l8d8f8az44-arduino-core/share/arduino/hardware/tools/avr/bin/avr-g++
Searching for avr-ar ... /nix/store/9anh71g9nc4na08cv2d655l8d8f8az44-arduino-core/share/arduino/hardware/tools/avr/bin/avr-ar
Searching for avr-objcopy ... /nix/store/9anh71g9nc4na08cv2d655l8d8f8az44-arduino-core/share/arduino/hardware/tools/avr/bin/avr-objcopy
src/sketch.ino
Searching for Arduino lib version file (version.txt) ... /nix/store/9anh71g9nc4na08cv2d655l8d8f8az44-arduino-core/share/arduino/lib/version.txt
Detecting Arduino software version ...  1.0.6 (1.0.6)
/nix/store/9anh71g9nc4na08cv2d655l8d8f8az44-arduino-core/share/arduino/hardware/tools/avr/bin/avr-gcc: line 3: /nix/store/9anh71g9nc4na08cv2d655l8d8f8az44-arduino-core/share/arduino/hardware/tools/avr/bin/../bin.gcc/avr-gcc: No such file or directory
make: *** [.build/uno/src/sketch.d] Error 127
Make failed with code 2
```

The compiler is there.

We need to patch the requested interpreter of `avr-gcc`. Currently:
`[Requesting program interpreter: /lib64/ld-linux-x86-64.so.2]`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4688
