From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] microscheme: update to latest release (0.9.1)
Date: Mon, 23 Feb 2015 19:00:59 +0000
Message-ID: <6541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6541
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Don't "externalize url/rev/sha256 to permit easier override".
  Just override 'src' itself. Then you can get the source from anywhere,
  not just git. I needed to touch this anyway, because I want to use
  fetchzip instead of fetchgit for releases (no need to clone repo).
- Latest release has "make install" fixes, simplifies our install.

---

@ardumont: The example you put in the commit message for adding microscheme fails for me, both with this and the previous version. I've stripped the -u and -d flag as I don't have hardware, but I don't think that matters:

```
$ ./result/bin/microscheme -m UNO -ac ./result/share/microscheme/examples/BLINK.ms
Microscheme 0.9.1, (C) Ryan Suchocki
>> Treeshaker: After 4 rounds: 87 globals purged! 22 bytes will be reserved.
>> 18 lines compiled OK
>> Assembling...
/nix/store/df458865akmncpd2qrp4xc3hw8s4gw5z-avr-gcc-libc/lib/gcc/avr/4.8.4/../../../../avr/bin/ld:.s: file format not recognized; treating as linker script
/nix/store/df458865akmncpd2qrp4xc3hw8s4gw5z-avr-gcc-libc/lib/gcc/avr/4.8.4/../../../../avr/bin/ld:.s:1: syntax error
collect2: error: ld returned 1 exit status
>> Warning: Command may have failed. (Exit code 256)
avr-objcopy: '.elf': No such file
>> Warning: Command may have failed. (Exit code 256)
>> Cleaning Up...
>> Finished.
```

```
$ ./result/bin/microscheme -m UNO -ac ./result/share/microscheme/examples/BLINK.ms
Microscheme 0.8, (C) Ryan Suchocki
>> Treeshaker: After 4 rounds: 84 globals purged! 22 bytes will be reserved.
>> 18 lines compiled OK
>> Assembling...
/nix/store/df458865akmncpd2qrp4xc3hw8s4gw5z-avr-gcc-libc/lib/gcc/avr/4.8.4/../../../../avr/bin/ld:.s: file format not recognized; treating as linker script
/nix/store/df458865akmncpd2qrp4xc3hw8s4gw5z-avr-gcc-libc/lib/gcc/avr/4.8.4/../../../../avr/bin/ld:.s:1: syntax error
collect2: error: ld returned 1 exit status
>> Warning: Command may have failed. (Exit code 256)
avr-objcopy: '.elf': No such file
>> Warning: Command may have failed. (Exit code 256)
>> Cleaning Up...
>> Finished.
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6541
base-commit: c97d7819ab5f4169509c6c27e1d65474d0ee4e94
