From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libnfc on macOS
Date: Sat, 04 Feb 2017 23:59:39 +0000
Message-ID: <22450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22450
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libnfc from the cache does not seem to work for me:

~~~~
$ nix-shell -p libnfc

[nix-shell:~]$ nfc-list
nfc-list uses libnfc 1.7.1
Segmentation fault: 11
~~~~

What happens is a null-pointer dereference somewhere inside IOKit:

~~~~
* thread #1: tid = 0x4e52b7, 0x00007fff92a1bb69 libobjc.A.dylib`objc_msgSend + 41, queue = 'com.apple.main-thread', stop reason = EXC_BAD_ACCESS (code=1, address=0x0)
  * frame #0: 0x00007fff92a1bb69 libobjc.A.dylib`objc_msgSend + 41
    frame #1: 0x00007fff7fd1700f IOKit`IORegistryEntrySearchCFProperty + 46
    frame #2: 0x00000001000c1bde libusb-1.0.0.dylib`process_new_device + 94
    frame #3: 0x00000001000bc68a libusb-1.0.0.dylib`darwin_init + 234
    frame #4: 0x00000001000b722f libusb-1.0.0.dylib`libusb_init + 559
    frame #5: 0x00000001000ae9cc libusb-0.1.4.dylib`usb_init + 28
    frame #6: 0x000000010009d5b0 libnfc.5.dylib`usb_prepare + 80
    frame #7: 0x000000010009db1e libnfc.5.dylib`acr122_usb_scan + 30
    frame #8: 0x0000000100091503 libnfc.5.dylib`nfc_list_devices + 563
    frame #9: 0x0000000100000ca4 nfc-list`main + 292
~~~~

I am really not sure what is going on, but what troubles me is that I cannot reproduce the build on my laptop: apparently, the examples depend on readline, which is not listed as a dependency.

~~~~
Making all in examples
make[2]: Entering directory '/private/tmp/libnfc-1.7.1/examples'
Making all in pn53x-tamashell-scripts
make[3]: Entering directory '/private/tmp/libnfc-1.7.1/examples/pn53x-tamashell-scripts'
make[3]: Nothing to be done for 'all'.
make[3]: Leaving directory '/private/tmp/libnfc-1.7.1/examples/pn53x-tamashell-scripts'
make[3]: Entering directory '/private/tmp/libnfc-1.7.1/examples'
  CC     nfc-anticol.o
  CCLD   nfc-anticol
  CC     nfc-dep-initiator.o
  CCLD   nfc-dep-initiator
  CC     nfc-dep-target.o
  CCLD   nfc-dep-target
  CC     nfc-emulate-forum-tag2.o
  CCLD   nfc-emulate-forum-tag2
  CC     nfc-emulate-tag.o
  CCLD   nfc-emulate-tag
  CC     nfc-emulate-uid.o
  CCLD   nfc-emulate-uid
  CC     nfc-mfsetuid.o
  CCLD   nfc-mfsetuid
  CC     nfc-poll.o
  CCLD   nfc-poll
  CC     nfc-relay.o
  CCLD   nfc-relay
  CC     pn53x-diagnose.o
  CCLD   pn53x-diagnose
  CC     pn53x-sam.o
  CCLD   pn53x-sam
  CC     pn53x-tamashell.o
pn53x-tamashell.c:48:12: fatal error: 'readline/readline.h' file not found
#  include <readline/readline.h>
           ^
1 error generated.
make[3]: *** [Makefile:616: pn53x-tamashell.o] Error 1
make[3]: Leaving directory '/private/tmp/libnfc-1.7.1/examples'
make[2]: *** [Makefile:688: all-recursive] Error 1
make[2]: Leaving directory '/private/tmp/libnfc-1.7.1/examples'
make[1]: *** [Makefile:387: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/libnfc-1.7.1'
make: *** [Makefile:296: all] Error 2
~~~~

How does the [job](http://hydra.nixos.org/build/46783117) manage to succeed on Hydra? What’s wrong with libnfc or libusb built on Hydra?

After I added `readline` as a dependency the build succeded and the resulting libnfc is fully functional.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22450
