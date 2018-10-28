From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: file 5.33 confuses ELF shared libraries as executables [was: patchelf: cannot find section .interp on Citrix Receiver after some upgrades]
Date: Sun, 28 Oct 2018 13:13:45 +0000
Message-ID: <41729.c433704241@nixpkgs.nixlore.dev>
In-Reply-To: <41729@nixpkgs.nixlore.dev>
References: <41729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41729#issuecomment-433704241
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like file was upgraded to 5.34 in 7be0521a25d and this is now fixed in both unstable & 18.09. What is the symptom you're experiencing?

```
$ nix-shell --pure -p file --command 'file /nix/store/*-glibc-*/lib/libc-*.so'
/nix/store/6fix3zqpnahyml8zp2sxi2rwan55rgb8-glibc-2.24/lib/libc-2.24.so:       ELF 64-bit LSB shared object, x86-64, version 1 (GNU/Linux), dynamically linked, interpreter
```
