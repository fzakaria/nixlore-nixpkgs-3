From: "eburimu" <eburimu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xfsprogs: fix cross compilation
Date: Thu, 29 Nov 2018 22:23:20 +0000
Message-ID: <51170.rc237682349@nixpkgs.nixlore.dev>
In-Reply-To: <51170.rc237333695@nixpkgs.nixlore.dev>
References: <51170@nixpkgs.nixlore.dev> <51170.rc237333695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51170#discussion_r237682349
X-GitHub-Login: eburimu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/xfsprogs/default.nix b/pkgs/tools/filesystems/xfsprogs/default.nix
> @@ -19,7 +20,8 @@ stdenv.mkDerivation rec {
> 
>    outputs = [ "bin" "dev" "out" "doc" ];
> 
> -  nativeBuildInputs = [ autoconf automake libtool gettext ];
> +  depsBuildBuild = [ buildPackages.stdenv.cc ];
> +  nativeBuildInputs = [ autoconf automake libtool gettext libuuid ];
>    propagatedBuildInputs = [ utillinux ]; # Dev headers include <uuid/uuid.h>

Finally, not that the current level of confusion is enough, the one below does not work.
```
 23   depsBuildBuild = [ buildPackages.stdenv.cc ];
 24   nativeBuildInputs = [ autoconf automake libtool gettext ] ; #libuuid ];                                                                                                                                                                  
 25   propagatedBuildInputs = [ utillinux ]; # Dev headers include <uuid/uuid.h>                                                                                                                                                               
 26   buildInputs = [ readline ];
 27   # disallowedReferences = [ autoconf automake libtool gettext libuuid  utillinux ];                        
```
```
  9984     [CC]     kmem.lo
  9985     [CC]     list_sort.lo
  9986     [CC]     logitem.lo
  9987 In file included from ../include/xfs.h:37:0,
  9988                  from crc32.c:37:
  9989 ../include/xfs/linux.h:20:10: fatal error: uuid/uuid.h: No such file or directory
  9990  #include <uuid/uuid.h>
  9991           ^~~~~~~~~~~~~
  9992 compilation terminated.
  9993 make[2]: *** [Makefile:138: crc32selftest] Error 1
  9994 make[2]: *** Waiting for unfinished jobs....
  9995 make[1]: *** [include/buildrules:36: libxfs] Error 2
  9996 make: *** [Makefile:76: default] Error 2
  9997 builder for '/nix/store/nrpsnxzfwqichx3nw0wamng91caqqqd7-xfsprogs-4.14.0-armv7l-unknown-linux-gnueabihf.drv' failed with exit code 2
  9998 error: build of '/nix/store/nrpsnxzfwqichx3nw0wamng91caqqqd7-xfsprogs-4.14.0-armv7l-unknown-linux-gnueabihf.drv' failed
```
This one doesn't fail at configuration stage but only in the build stage.
