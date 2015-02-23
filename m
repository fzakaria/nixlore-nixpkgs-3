From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microscheme: update to latest release (0.9.1)
Date: Mon, 23 Feb 2015 19:03:27 +0000
Message-ID: <6541.c75608445@nixpkgs.nixlore.dev>
In-Reply-To: <6541@nixpkgs.nixlore.dev>
References: <6541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6541#issuecomment-75608445
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And this is from the release-14.12 branch, where avr-gcc still is on 4.6.3 (but we have the same error):

```
$ ./result/bin/microscheme -m UNO -ac ./result/share/microscheme/examples/BLINK.ms
Microscheme 0.8, (C) Ryan Suchocki
>> Treeshaker: After 4 rounds: 84 globals purged! 22 bytes will be reserved.
>> 18 lines compiled OK
>> Assembling...
/nix/store/y6k2gyb28a9zk5m5qy84pwn6xg66ancl-avr-gcc-libc/lib/gcc/avr/4.6.3/../../../../avr/bin/ld:.s: file format not recognized; treating as linker script
/nix/store/y6k2gyb28a9zk5m5qy84pwn6xg66ancl-avr-gcc-libc/lib/gcc/avr/4.6.3/../../../../avr/bin/ld:.s:1: syntax error
collect2: ld returned 1 exit status
>> Warning: Command may have failed. (Exit code 256)
avr-objcopy: '.elf': No such file
>> Warning: Command may have failed. (Exit code 256)
>> Cleaning Up...
>> Finished.
```
