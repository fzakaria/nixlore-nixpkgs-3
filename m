From: "eburimu" <eburimu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build=host=x86 target=arm python
Date: Fri, 30 Nov 2018 22:31:28 +0000
Message-ID: <51295.c443359508@nixpkgs.nixlore.dev>
In-Reply-To: <51295@nixpkgs.nixlore.dev>
References: <51295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51295#issuecomment-443359508
X-GitHub-Login: eburimu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @matthewbauer,

Thnx for the notes, much appreciated.

This might be lacking the details nevertheless, summarizes the problem. I was working on libnl and come accross the following problem. 

```
  9985 building 'netlink/_capi' extension
  9986 swigging ./netlink/capi.i to ./netlink/capi_wrap.c
  9987 swig -python -O -nodefaultctor -o ./netlink/capi_wrap.c ./netlink/capi.i
  9988 creating build/temp.linux-x86_64-2.7
  9989 creating build/temp.linux-x86_64-2.7/netlink
  9990 armv7l-unknown-linux-gnueabihf-gcc -fno-strict-aliasing -g -O2 -DNDEBUG -g -fwrapv -O3 -Wall -Wstrict-prototypes -fPIC -I../include -I../include -I/nix/store/h8i5qadlm6vfxayiizyk37k7f2m1a4h1-python-2.7.15/include/python2.7 -c ./net\
       link/capi_wrap.c -o build/temp.linux-x86_64-2.7/./netlink/capi_wrap.o
  9991 In file included from /nix/store/h8i5qadlm6vfxayiizyk37k7f2m1a4h1-python-2.7.15/include/python2.7/Python.h:61:0,
  9992                  from ./netlink/capi_wrap.c:150:
  9993 /nix/store/h8i5qadlm6vfxayiizyk37k7f2m1a4h1-python-2.7.15/include/python2.7/pyport.h:895:2: error: #error "LONG_BIT definition appears wrong for platform (bad gcc/glibc config?)."
  9994  #error "LONG_BIT definition appears wrong for platform (bad gcc/glibc config?)."
  9995   ^~~~~
  9996 error: command 'armv7l-unknown-linux-gnueabihf-gcc' failed with exit status 1
  9997 builder for '/nix/store/hhnz2ymk3c6cvb2993b7if939l90bsc1-libnl-3.4.0-armv7l-unknown-linux-gnueabihf.drv' failed with exit code 1
  9998 error: build of '/nix/store/hhnz2ymk3c6cvb2993b7if939l90bsc1-libnl-3.4.0-armv7l-unknown-linux-gnueabihf.drv' failed
```

I thought I might need such a python yet you now say I might get away without it. In this build process, swig spits a c file that arm gcc tries to compile but the includes are wrong. They are from the x86.

Let me know if this belongs to the set of corner cases that you've ran into.
Maybe fixd via depsBuildBuild?

ps. This is similar to https://github.com/NixOS/nixpkgs/issues/50925 so two outstanding specific to this.

best.
