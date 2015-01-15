From: "lfont" <lfont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: btsync crash on startup
Date: Thu, 15 Jan 2015 11:36:35 +0000
Message-ID: <5781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5781
X-GitHub-Login: lfont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-1.8
nixpkgs-unstable

I can run `btsync --help` but all others invocations does not work.
btsync just exits with an error code 1.

`ldd` gives me:
        _linux-vdso.so.1 =>  (0x00007fe857092000)
        librt.so.1 => /nix/store/nrxyygy0wqski1klq0305d3h523k41ps-glibc-2.20/lib/librt.so.1 (0x00007fe856e88000)
        libcrypt.so.1 => /nix/store/nrxyygy0wqski1klq0305d3h523k41ps-glibc-2.20/lib/libcrypt.so.1 (0x00007fe856c4c000)
        libdl.so.2 => /nix/store/nrxyygy0wqski1klq0305d3h523k41ps-glibc-2.20/lib/libdl.so.2 (0x00007fe856a48000)
        libm.so.6 => /nix/store/nrxyygy0wqski1klq0305d3h523k41ps-glibc-2.20/lib/libm.so.6 (0x00007fe856745000)
        libpthread.so.0 => /nix/store/nrxyygy0wqski1klq0305d3h523k41ps-glibc-2.20/lib/libpthread.so.0 (0x00007fe856529000)
        libc.so.6 => /nix/store/nrxyygy0wqski1klq0305d3h523k41ps-glibc-2.20/lib/libc.so.6 (0x00007fe85618b000)
        /nix/store/nrxyygy0wqski1klq0305d3h523k41ps-glibc-2.20/lib/ld-linux-x86-64.so.2 => /lib64/ld-linux-x86-64.so.2 (0x00007fe857094000)_

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5781
