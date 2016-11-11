From: "FPtje" <FPtje@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wvdial segmentation fault
Date: Fri, 11 Nov 2016 13:37:49 +0000
Message-ID: <20344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20344
X-GitHub-Login: FPtje
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Wvdial crashes and burns with a segmentation fault when run. The cause is probably in wvstreams somewhere.

### Steps to reproduce
- Connect some USB modem
- Make sure it's switched to the right mode with `usb_modeswitch`
- import `<nixpkgs/nixos/modules/programs/wvdial.nix>` in configuration
- Set the following option (or use your own config):
```nix
environment.wvdial.dialerDefaults = ''
    Init1 = ATZ0
    Init2 = ATQ0 V1 E1 S0=0
    Init3 = AT+CGDCONT=1,"IP","internet"
    Modem Type = Analog Modem
    ISDN = 0
    Phone = *99#
    Modem = /dev/ttyUSB1
    Username = <retracted>
    Password = <retracted>
    Baud = 9600
  '';
```
- run `sudo wvdial`
- Observe the following output:
```
$ sudo wvdial
--> WvDial: Internet dialer version 1.61
--> Initializing modem.
--> Sending: ATZ0
ATZ0
OK
--> Sending: ATQ0 V1 E1 S0=0
ATQ0 V1 E1 S0=0
OK
--> Sending: AT+CGDCONT=1,"IP","internet"
AT+CGDCONT=1,"IP","internet"
OK
--> Modem initialized.
--> Sending: ATDT*99#
--> Waiting for carrier.
ATDT*99#
CONNECT
--> Carrier detected.  Waiting for prompt.
[1]    17578 segmentation fault  sudo wvdial
```
## Notes
- It might be related to #16113
- I've tried rebuilding wvstreams with `-O0` as described [here](https://bystricky.de/?p=4), but had no effect. I'm currently trying other things. I'll update the issue when progress is made.
- The problem is reproducible on both a Raspberry Pi device and my x86_64 laptop.
- This is what I was able to get on the raspberry Pi from gdb. Note that the Raspberry Pi has the segmentation fault after `Modem initialized` as opposed to my laptop, which has it thrown after `Carrier detected.  Waiting for prompt.`.
```
--> Modem initialized.

Program received signal SIGSEGV, Segmentation fault.
0xb6d39564 in WvTaskMan::_stackmaster() () from /nix/store/nrx3wjg7vyji31s3dnbqvgazaldd750f-wvstreams-4.6.1/lib/libwvbase.so.4.6
(gdb) list
1	../../../gcc-5.4.0/libgcc/config/arm/lib1funcs.S: No such file or directory.
```
- When building `wvstreams` and `wvdial` with debugging symbols I get the following error instead of a segfault:
```
wvdial: utils/wvtask.cc:500: static void WvTaskMan::do_task(): Assertion `task' failed.
```
- I downloaded a whole bunch of patches from the [Debian package](https://packages.debian.org/source/testing/wvstreams), but it doesn't fix the issue. The Debian version of `wvdial` *does* work, which is odd.
- The very hopeful "magic number fix" patch from [this discussion](https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=674006) does not resolve the issue.

## Technical details
NixOS version: `16.09pre-git (Flounder)`
Nix: 1.11.4
nixpkgs: 16.09pre-git (1e1112e)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20344
