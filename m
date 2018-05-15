From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RFC] pythonPackages.libnl: init+bump at 3.4.0
Date: Tue, 15 May 2018 10:55:04 +0000
Message-ID: <40470.c389126169@nixpkgs.nixlore.dev>
In-Reply-To: <40470@nixpkgs.nixlore.dev>
References: <40470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40470#issuecomment-389126169
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The examples you've shown seem to all have the binding generation part of their buildsystem. That's not the case for libnl so I will still need some kind of python packaging (to run python tests)
I ended up moving the `python` folder to a `py` output but it just contains the source, not a python package.
Also there seems to be tests to run too. I managed to
```
{ buildPythonPackage, pkgconfig, src, isPy3k, libnl, swig, file }:
buildPythonPackage {
  pname = "libnl";
  inherit (libnl) version  patches meta;

  src=libnl.py;

  disabled = isPy3k;

  buildInputs = [ pkgconfig swig libnl libnl.dev ];
}
```
what I don't get though is why the python package won't compile even though I provided the  libnl.dev output aong with pkgconfig; the correct include path (sthg like /nix/store/d29dwbldfg8qsgcsgp4ic14av9iw5rlw-libnl-3.4.0-dev/include/libnl3) won't appear in gcc command line:
```

building 'netlink/_capi' extension
swigging ./netlink/capi.i to ./netlink/capi_wrap.c
swig -python -O -nodefaultctor -o ./netlink/capi_wrap.c ./netlink/capi.i
creating build/temp.linux-x86_64-2.7
creating build/temp.linux-x86_64-2.7/netlink
gcc -fno-strict-aliasing -g -O2 -DNDEBUG -g -fwrapv -O3 -Wall -Wstrict-prototypes -fPIC -I../include -I../include -I/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/include/python2.7 -c ./netlink/capi_wrap.c -o build/temp.linux-x86_64-2.7/./netlink/capi_wrap.o
./netlink/capi_wrap.c:3070:10: fatal error: netlink/netlink.h: No such file or directory
 #include <netlink/netlink.h>
          ^~~~~~~~~~~~~~~~~~~
compilation terminated.
error: command 'gcc' failed with exit status 1
note: keeping build directory '/tmp/nix-build-python2.7-libnl-3.4.0.drv-0'

```
