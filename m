From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: darwin: scdaemon built with gnupg21 crashes on startup
Date: Wed, 16 Nov 2016 23:02:04 +0000
Message-ID: <20484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20484
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you build gnupg21 and then run:
```
~/.nix-profile/libexec/scdaemon --server --verbose --no-detach
```
It will immediately die with `Segmentation fault: 11`.  Here is the stack trace:
```
(lldb) run
scdaemon[67198]: handler for fd -1 started
Process 67198 stopped
* thread #2: tid = 0x3a25f, 0x00007fff86bda4e9 libobjc.A.dylib`objc_msgSend + 41, stop reason = EXC_BAD_ACCESS (code=1, address=0x0)
    frame #0: 0x00007fff86bda4e9 libobjc.A.dylib`objc_msgSend + 41
libobjc.A.dylib`objc_msgSend:
->  0x7fff86bda4e9 <+41>: cmpq   (%r10), %rsi
    0x7fff86bda4ec <+44>: jne    0x7fff86bda4f2            ; <+50>
    0x7fff86bda4ee <+46>: jmpq   *0x8(%r10)
    0x7fff86bda4f2 <+50>: cmpq   $0x1, (%r10)

Process 67198 launched: '/Users/johnw/.nix-profile/libexec/scdaemon' (x86_64)
(lldb) bt
* thread #2: tid = 0x3a25f, 0x00007fff86bda4e9 libobjc.A.dylib`objc_msgSend + 41, stop reason = EXC_BAD_ACCESS (code=1, address=0x0)
  * frame #0: 0x00007fff86bda4e9 libobjc.A.dylib`objc_msgSend + 41
    frame #1: 0x00007fff998e6adc IOKit`IORegistryEntrySearchCFProperty + 46
    frame #2: 0x00000001001a7bde libusb-1.0.0.dylib`process_new_device + 94
    frame #3: 0x00000001001a268a libusb-1.0.0.dylib`darwin_init + 234
    frame #4: 0x000000010019d22f libusb-1.0.0.dylib`libusb_init + 559
    frame #5: 0x0000000100010643 scdaemon`ccid_open_reader + 99
    frame #6: 0x0000000100007e85 scdaemon`apdu_open_reader + 133
    frame #7: 0x0000000100003ee7 scdaemon`scd_command_handler + 471
    frame #8: 0x0000000100003544 scdaemon`start_connection_thread + 148
    frame #9: 0x0000000100195f8e libnpth.0.dylib`thread_start + 30
    frame #10: 0x00007fff8fb9399d libsystem_pthread.dylib`_pthread_body + 131
    frame #11: 0x00007fff8fb9391a libsystem_pthread.dylib`_pthread_start + 168
    frame #12: 0x00007fff8fb91351 libsystem_pthread.dylib`thread_start + 13
```
This prevents smart cards from being used with GnuPG 2.1.  I'm able to use `scdaemon` from GPGTools just fine with Nix's gnupg21.  Here are the binaries linked against Nix's `scdaemon`:
```
15:00:53 Vulcan:~/bae/xhtml-deliverable $ otool -L ~/.nix-profile/libexec/scdaemon
/Users/johnw/.nix-profile/libexec/scdaemon:
	/nix/store/bz5pf8mmfknv85w64xdvx0qbzvdsjqcb-libgcrypt-1.7.3/lib/libgcrypt.20.dylib (compatibility version 22.0.0, current version 22.3.0)
	/nix/store/i8a9vwkf7ijzkj8q5h051bal2wmqpisv-libgpg-error-1.24/lib/libgpg-error.0.dylib (compatibility version 20.0.0, current version 20.1.0)
	/nix/store/qmgn7wq1psm8mkvab8bn60pk2fs10x2k-libksba-1.3.5/lib/libksba.8.dylib (compatibility version 20.0.0, current version 20.6.0)
	/nix/store/dgh61053wlc50zil8hswafzg29b04xac-libassuan-2.4.3/lib/libassuan.0.dylib (compatibility version 8.0.0, current version 8.3.0)
	/nix/store/kmjlaad8ddlsd6mbrqmximgdrwk2rdj4-npth-1.2/lib/libnpth.0.dylib (compatibility version 1.0.0, current version 1.5.0)
	/nix/store/p6r0hq4drx20nic9b8hdnpxdghjm3xjb-libusb-1.0.20/lib/libusb-1.0.0.dylib (compatibility version 2.0.0, current version 2.0.0)
	/nix/store/wg557dq764j8x4q49c01vczs8fl4z5sn-CF-osx-10.9.5/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation (compatibility version 150.0.0, current version 855.15.0)
	/System/Library/Frameworks/IOKit.framework/Versions/A/IOKit (compatibility version 1.0.0, current version 275.0.0)
	/nix/store/vii41bjljhdsa655yww4jcymnibhv039-gettext-0.19.8/lib/libintl.9.dylib (compatibility version 11.0.0, current version 11.4.0)
	/nix/store/wr4xak6fw0prhdx8qbaf8pijcp1iyajm-libiconv-osx-10.11.6/lib/libiconv.dylib (compatibility version 7.0.0, current version 7.0.0)
	/nix/store/a131zkygxrk04qs2kl3vq83z1wnhh03c-Libsystem-osx-10.11.6/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1226.10.1)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20484
