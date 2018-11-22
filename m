From: "eburimu" <eburimu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsCross.armv7l-hf-multiplatform.btrfs-progs fails to build
Date: Thu, 22 Nov 2018 23:55:52 +0000
Message-ID: <50925.c441135199@nixpkgs.nixlore.dev>
In-Reply-To: <50925@nixpkgs.nixlore.dev>
References: <50925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50925#issuecomment-441135199
X-GitHub-Login: eburimu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to add the following and make pkg-config work.
```
  PKG_CONFIG_PATH = "${buildPackages.python3Packages.python}/lib/pkgconfig";
```
Then I've got the following:
```
  9987 rm btrfs-man5.xml btrfs-ioctl.xml
  9988     [PY]     libbtrfsutil
  9989 In file included from /nix/store/1sf1lkplgwrp0c3b7m8329gcrbw1isk0-python3-3.7.1/include/python3.7m/Python.h:53:0,
  9990                  from btrfsutilpy.h:27,
  9991                  from error.c:20:
  9992 /nix/store/1sf1lkplgwrp0c3b7m8329gcrbw1isk0-python3-3.7.1/include/python3.7m/pyport.h:699:2: error: #error "LONG_BIT definition appears wrong for platform (bad gcc/glibc config?)."
  9993  #error "LONG_BIT definition appears wrong for platform (bad gcc/glibc config?)."
  9994   ^~~~~
  9995 error: command 'armv7l-unknown-linux-gnueabihf-gcc' failed with exit status 1
  9996 make: *** [Makefile:435: libbtrfsutil_python] Error 1
  9997 builder for '/nix/store/hwmp1f51iryjwf9afka3f4rw7g3sr7ac-btrfs-progs-4.19-armv7l-unknown-linux-gnueabihf.drv' failed with exit code 2
  9998 error: build of '/nix/store/hwmp1f51iryjwf9afka3f4rw7g3sr7ac-btrfs-progs-4.19-armv7l-unknown-linux-gnueabihf.drv' failed

```
