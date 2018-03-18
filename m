From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [18.03] firefox updates (59.0 -> 59.0.1, firefox-esr: 52.7.1esr -> 52.7.2esr)
Date: Sun, 18 Mar 2018 20:04:33 +0000
Message-ID: <37309.c374039879@nixpkgs.nixlore.dev>
In-Reply-To: <37309@nixpkgs.nixlore.dev>
References: <37309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37309#issuecomment-374039879
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

59.0.1 did compile fine for me. The issue seems to be with some paxctl call:
```
WARNING: Found 21 duplicated files taking 243077 bytes (uncompressed)
# Package mozharness
/build/mozilla-release-3db9e3d52b17563efca181ccbb50deb8660c59ae/obj-x86_64-pc-linux-gnu/_virtualenv/bin/python -m mozbuild.action.test_archive  mozharness /build/mozilla-release-3db9e3d52b17563efca181ccbb50deb8660c59ae/obj-x86_64-pc
-linux-gnu/dist/mozharness.zip
Wrote 546 files in 2469259 bytes to mozharness.zip in 0.21s
Packing stylo binding files...
cd '../../dist/rust_bindings/style' && \
        zip -r5D '/build/mozilla-release-3db9e3d52b17563efca181ccbb50deb8660c59ae/obj-x86_64-pc-linux-gnu/dist/firefox-59.0.1.en-US.linux-x86_64.stylo-bindings.zip' .
  adding: atom_macro.rs (deflated 93%)
  adding: pseudo_element_definition.rs (deflated 91%)
  adding: bindings.rs (deflated 88%)
  adding: structs.rs (deflated 89%)
../../config/nsinstall -D /nix/store/azqq6pdx03k65qn6fjzyza6cb5iv3ygi-firefox-unwrapped-59.0.1/lib/firefox
(cd ../../dist/firefox && /nix/store/2p00w952ljb1172nsf3jm7nsjgsw5qpw-gnutar-1.30/bin/tar --exclude=precomplete --exclude=.mkdir.done -chf - .) | \
  (cd /nix/store/azqq6pdx03k65qn6fjzyza6cb5iv3ygi-firefox-unwrapped-59.0.1/lib/firefox && tar -xf -)
../../config/nsinstall -D /nix/store/azqq6pdx03k65qn6fjzyza6cb5iv3ygi-firefox-unwrapped-59.0.1/bin
rm -f -f /nix/store/azqq6pdx03k65qn6fjzyza6cb5iv3ygi-firefox-unwrapped-59.0.1/bin/firefox
ln -s /nix/store/azqq6pdx03k65qn6fjzyza6cb5iv3ygi-firefox-unwrapped-59.0.1/lib/firefox/firefox /nix/store/azqq6pdx03k65qn6fjzyza6cb5iv3ygi-firefox-unwrapped-59.0.1/bin
make[1]: Leaving directory '/build/mozilla-release-3db9e3d52b17563efca181ccbb50deb8660c59ae/obj-x86_64-pc-linux-gnu/browser/installer'
PaX control v0.9
Copyright 2004,2005,2006,2007,2009,2010,2011,2012,2014 PaX Team <pageexec@freemail.hu>

usage: paxctl <options> <files>

options:
        -p: disable PAGEEXEC            -P: enable PAGEEXEC
        -e: disable EMUTRAMP            -E: enable EMUTRAMP
        -m: disable MPROTECT            -M: enable MPROTECT
        -r: disable RANDMMAP            -R: enable RANDMMAP
        -x: disable RANDEXEC            -X: enable RANDEXEC
        -s: disable SEGMEXEC            -S: enable SEGMEXEC

        -v: view flags                  -z: restore default flags
        -q: suppress error messages     -Q: report flags in short format
        -c: convert PT_GNU_STACK into PT_PAX_FLAGS (see manpage!)
        -C: create PT_PAX_FLAGS (see manpage!)
builder for '/nix/store/qb5q6sh95r4v04nimirhcajsh9vxh8hv-firefox-unwrapped-59.0.1.drv' failed with exit code 1
cannot build derivation '/nix/store/57f69iidv3s7xlgc2b4a5q3cbxvkw8gg-firefox-59.0.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/57f69iidv3s7xlgc2b4a5q3cbxvkw8gg-firefox-59.0.1.drv' failed
```
I'll try to investigate further.
