From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jq-1.4:
Date: Fri, 12 Sep 2014 14:26:49 +0000
Message-ID: <4052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4052
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

after installing jq on my nixos installation:
```
nix-env -i jq
```
- 14.10pre47389.477eb18 (Caterpillar)
- nix-channel --list -> nixpkgs http://nixos.org/channels/nixpkgs-unstable

i get this error:
```
# jq
jq: error while loading shared libraries: libjq.so.1: cannot open shared object file: No such file or   directory
```
# using nix-shell '<nixpkgs>' -A jq

i tried to find out what could be the problem:
```
 nix-shell '<nixpkgs>' -A jq
 unpackPhase
 cd jq-1.4/
 configurePhase
 buildPhase
 ldd jq
    linux-vdso.so.1 (0x00007fff081b6000)
    libjq.so.1 => /tmp/ab/jq-1.4/.libs/libjq.so.1 (0x00007f8518a93000)
    libm.so.6 => /nix/store/ywxpkmy9kagcsvbjjhi46pr4xwpd6sfm-glibc-2.19/lib/libm.so.6 (0x00007f8518792000)
    libc.so.6 => /nix/store/ywxpkmy9kagcsvbjjhi46pr4xwpd6sfm-glibc-2.19/lib/libc.so.6 (0x00007f85183e5000)
    /nix/store/ywxpkmy9kagcsvbjjhi46pr4xwpd6sfm-glibc-2.19/lib/ld-linux-x86-64.so.2 (0x00007f8518cc5000)

./jq

jq - commandline JSON processor [version 1.4]
Usage: ./jq [options] <jq filter> [file...]

For a description of the command line options and
how to write jq filters (and why you might want to)
see the jq manpage, or the online documentation at
http://stedolan.github.com/jq
```
# conclusion

jq does not manage to install the libraries into ~/.nix-profile/lib/ using 'nix-env -i jq', but why?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4052
